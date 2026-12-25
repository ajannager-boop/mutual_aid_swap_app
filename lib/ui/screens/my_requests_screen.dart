import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/demo/demo_store.dart';
import '../../core/l10n/l10n.dart';
import '../../core/models/application_model.dart';
import '../../core/models/request_model.dart';
import '../../core/messaging/messaging_service.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../widgets/category_style.dart';
import 'request_form.dart';

class MyRequestsScreen extends ConsumerStatefulWidget {
  const MyRequestsScreen({super.key});
  @override
  ConsumerState<MyRequestsScreen> createState() => _MyRequestsScreenState();
}

class _MyRequestsScreenState extends ConsumerState<MyRequestsScreen> {
  final List<RequestModel> _all = [];
  final List<ApplicationModel> _apps = [];
  late final StreamSubscription<List<RequestModel>> _reqSub;
  late final StreamSubscription<List<ApplicationModel>> _appSub;

  String get _uid {
    if (DemoStore.instance.demoMode) return DemoStore.demoUid;
    try {
      return FirebaseAuth.instance.currentUser?.uid ?? '';
    } catch (_) {
      return '';
    }
  }

  @override
  void initState() {
    super.initState();
    _reqSub = ref.read(requestRepositoryProvider).watchRequests().listen((list) {
      if (mounted) {
        setState(() {
          _all
            ..clear()
            ..addAll(list);
        });
      }
    });
    _appSub = ref.read(applicationRepositoryProvider).watchApplications().listen((list) {
      if (mounted) {
        setState(() {
          _apps
            ..clear()
            ..addAll(list);
        });
      }
    });
  }

  @override
  void dispose() {
    _reqSub.cancel();
    _appSub.cancel();
    super.dispose();
  }

  Future<void> _delete(RequestModel r) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('İsteği sil?'),
        content: Text('"${r.title}" kalıcı olarak silinecek.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Row(children: [const Icon(Icons.close_rounded, size: 16), const SizedBox(width: 4), const Text('Vazgeç')])),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Row(children: [const Icon(Icons.delete_rounded, size: 16), const SizedBox(width: 4), const Text('Sil')])),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(requestRepositoryProvider).deleteRequest(r.id);
    MessagingService.instance.sendNotification(
      title: L10n.t('myreqs_delete_notif_title'),
      body: L10n.t('myreqs_delete_notif_body', args: ['${r.title}']),
    );
  }

  Future<void> _close(RequestModel r) async {
    await ref.read(requestRepositoryProvider).setStatus(r.id, 'closed');
    MessagingService.instance.sendNotification(
      title: L10n.t('myreqs_close_notif_title'),
      body: L10n.t('myreqs_close_notif_body', args: ['${r.title}']),
    );
  }

  Future<void> _accept(ApplicationModel a, bool accept) async {
    await ref
        .read(applicationRepositoryProvider)
        .setStatus(a.id, accept ? 'active' : 'rejected');
    MessagingService.instance.sendNotification(
      title: accept ? L10n.t('myreqs_accept_title') : L10n.t('myreqs_reject_title'),
      body: accept ? L10n.t('myreqs_accept_body') : L10n.t('myreqs_reject_body'),
    );
  }

  String _statusLabel(String s) {
    switch (s) {
      case 'open':
        return L10n.t('status_open');
      case 'completed':
        return L10n.t('status_completed');
      case 'closed':
        return L10n.t('status_closed');
      case 'expired':
        return L10n.t('status_expired');
      default:
        return s;
    }
  }

  Color _statusColor(String s) {
    switch (s) {
      case 'open':
        return AppColors.primary;
      case 'completed':
        return const Color(0xFF2E7D32);
      case 'closed':
        return const Color(0xFF6B7C82);
      case 'expired':
        return const Color(0xFFC62828);
      default:
        return const Color(0xFFF57C00);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mine = _all.where((r) => r.ownerId == _uid).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final text = AppColors.textOf(context);
    final muted = AppColors.mutedOf(context);
    final surface = AppColors.surfaceOf(context);
    return Scaffold(
      appBar: AppBar(title: Text(L10n.t('my_requests'))),
      body: mine.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.inbox_outlined, size: 56, color: muted),
                  const SizedBox(height: 12),
                  Text(
                    'Henüz istek oluşturmadın',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: text),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Ana sayfadaki "İstek Ekle" ile başlayabilirsin.',
                    style: TextStyle(fontSize: 13, color: muted),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: mine.length,
              itemBuilder: (ctx, i) {
                final r = mine[i];
                final style = categoryStyle(r.offerCategory);
                final incoming = _apps
                    .where((a) => a.requestId == r.id && a.ownerId == _uid)
                    .toList();
                final color = _statusColor(r.status);
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: surface,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: style.gradient),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(style.icon, color: Colors.white, size: 20),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              r.title,
                              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: text),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.14),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              _statusLabel(r.status),
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        r.description,
                        style: TextStyle(fontSize: 13, color: muted),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (incoming.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          'Gelen ilgiler (${incoming.length})',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: text),
                        ),
                        ...incoming.map(
                          (a) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Row(
                              children: [
                                Icon(Icons.person_rounded, size: 16, color: muted),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    a.applicantId,
                                    style: TextStyle(fontSize: 12, color: muted),
                                  ),
                                ),
                                if (a.status == 'pending') ...[
                                  TextButton(
                                    onPressed: () => _accept(a, false),
                                    child: const Text('Reddet'),
                                  ),
                                  FilledButton(
                                    onPressed: () => _accept(a, true),
                                    child: const Text('Kabul Et'),
                                  ),
                                ] else
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.softOf(context),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      a.status,
                                      style: TextStyle(fontSize: 11, color: muted),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (r.status == 'open') ...[
                            TextButton.icon(
                              onPressed: () => _close(r),
                              icon: const Icon(Icons.close_rounded, size: 16),
                              label: const Text('Kapat'),
                            ),
                            TextButton.icon(
                              onPressed: () => showDialog<bool>(
                                context: context,
                                builder: (_) => RequestFormDialog(existing: r),
                              ),
                              icon: const Icon(Icons.edit_rounded, size: 16),
                              label: const Text('Düzenle'),
                            ),
                          ],
                          TextButton.icon(
                            onPressed: () => _delete(r),
                            icon: const Icon(Icons.delete_outline_rounded, size: 16),
                            label: const Text('Sil'),
                            style: TextButton.styleFrom(
                              foregroundColor: const Color(0xFFC62828),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}