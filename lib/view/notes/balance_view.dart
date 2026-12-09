import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:go_router/go_router.dart';
import '../../core/navigation/routes.dart';
import 'package:notes_spents/view/notes/widgtes/logout_alert_dialog.dart';
import 'package:notes_spents/view_mode/auth/auth_view_model.dart';
import 'package:notes_spents/view_mode/note/note_view_model.dart';
import 'package:notes_spents/view_mode/spents/spents_view_model.dart';

import '../../injection_container.dart';

class BalanceView extends StatefulWidget {
  final String userId;
  const BalanceView({super.key, required this.userId});

  @override
  State<BalanceView> createState() => _BalanceViewState();
}

class _BalanceViewState extends State<BalanceView> {
  late ActivesViewModel viewActive;
  late SpentsViewModel viewSpent;
  final AuthViewModel _authViewModel = locator<AuthViewModel>();

  @override
  void initState() {
    super.initState();
    viewActive = locator<ActivesViewModel>(param1: widget.userId);
    viewActive.loadActives();

    viewSpent = locator<SpentsViewModel>(param1: widget.userId);
    viewSpent.loadSpent();
  }

  double _sumAmounts(Iterable<dynamic> items) {
    return items.fold<double>(0.0, (sum, item) => sum + (item.amount as num).toDouble());
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = _authViewModel.user?.id ?? widget.userId;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Estado de cuenta', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
              tooltip: 'Cerrar Sesión',
              onPressed: () {
                LogoutAlertDialog.showLogoutDialog(context, _authViewModel);
              },
            ),
          ),
        ],
      ),
      body: Observer(
        builder: (_) {
          if (viewActive.isLoading || viewSpent.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final totalActives = _sumAmounts(viewActive.active);
          final totalSpents = _sumAmounts(viewSpent.spent);
          final balance = totalActives - totalSpents;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ListTile(
                title: const Text('Total de activos'),
                subtitle: Text('\$${totalActives.toStringAsFixed(2)}'),
                trailing: IconButton(
                  icon: const Icon(Icons.chevron_right, color: Colors.blue),
                  onPressed: () => context.goNamed('actives', extra: currentUserId),
                ),
              ),
              ListTile(
                title: const Text('Total de gastos'),
                subtitle: Text('\$${totalSpents.toStringAsFixed(2)}'),
                trailing: IconButton(
                  icon: const Icon(Icons.chevron_right, color: Colors.red),
                  onPressed: () => context.goNamed('spents', extra: currentUserId),
                ),
              ),
              const Divider(),
              ListTile(
                title: const Text('Balance disponible', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('\$${balance.toStringAsFixed(2)}'),
              ),
            ],
          );
        },
      ),
    );
  }
}