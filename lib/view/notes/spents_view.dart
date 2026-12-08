import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:notes_spents/model/spents.dart';
import 'package:notes_spents/view/notes/widgtes/logout_alert_dialog.dart';
import 'package:notes_spents/view_mode/auth/auth_view_model.dart';
import 'package:notes_spents/view_mode/spents/spents_view_model.dart';

import '../../injection_container.dart';

class SpentsView extends StatefulWidget {
  final String userId;
  const SpentsView({super.key, required this.userId});

  @override
  State<SpentsView> createState() => _SpentsViewState();
}

class _SpentsViewState extends State<SpentsView> {
  late SpentsViewModel viewSpents;
  final AuthViewModel _authViewModel = locator<AuthViewModel>();

  @override
  void initState() {
    super.initState();
    viewSpents = locator<SpentsViewModel>(param1: widget.userId);
    viewSpents.loadSpent();
  }

  void _showNoteDialog({
    SpentsModel? spent,
    String currentTitle = '',
    double? currentvolume,
    double currentamount = 0.0,
  }) {
    final titleCtrl = TextEditingController(text: currentTitle);
    final volumeCtrl = TextEditingController(
      text: currentvolume != null ? currentvolume.toString() : '',
    );
    final amountCtrl = TextEditingController(
      text: currentamount > 0 ? currentamount.toString() : '',
    );

    if (spent != null) {
      titleCtrl.text = spent.title;
      volumeCtrl.text = spent.volume?.toString() ?? '';
      amountCtrl.text = spent.amount.toString();
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(spent == null ? 'Añadir Gasto' : 'Editar Gasto'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Título'),
            ),
            TextField(
              controller: volumeCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Cantidad'),
            ),
            TextField(
              controller: amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Costo'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              final String title = titleCtrl.text.trim();
              final double volume =
                  double.tryParse(volumeCtrl.text.trim().replaceAll(',', '.')) ?? 0.0;
              final double amount =
                  double.tryParse(amountCtrl.text.trim().replaceAll(',', '.')) ?? 0.0;

              if (spent == null) {
                viewSpents.addspent(title, volume, amount);
              } else {
                viewSpents.editspent(
                  spent.copywith(title: title, volume: volume, amount: amount),
                );
              }
              Navigator.pop(context);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    ).then((_) {
      titleCtrl.dispose();
      volumeCtrl.dispose();
      amountCtrl.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Gastos', style: TextStyle(fontWeight: FontWeight.bold)),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNoteDialog(),
        child: const Icon(Icons.add),
      ),
      body: Observer(
        builder: (_) {
          if (viewSpents.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (viewSpents.spent.isEmpty) {
            return const Center(child: Text('No hay gastos para mostrar'));
          }
          return ListView.builder(
            itemCount: viewSpents.spent.length,
            itemBuilder: (_, index) {
              final spent = viewSpents.spent[index];
              return ListTile(
                title: Text(spent.title),
                subtitle: Text(
                  '${spent.amount.toStringAsFixed(2)} con: ${(spent.volume ?? 0).toStringAsFixed(2)}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _showNoteDialog(spent: spent),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => viewSpents.removespent(spent.id!),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}