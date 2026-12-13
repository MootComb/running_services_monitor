import 'package:flutter/material.dart';
import 'package:running_services_monitor/bloc/signature_bloc/signature_bloc.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/models/service_info.dart';

class SignatureScanButton extends StatelessWidget {
  final List<AppProcessInfo> apps;

  const SignatureScanButton({super.key, required this.apps});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.loc.scanSignatures,
      icon: const Icon(Icons.fingerprint),
      onPressed: apps.isEmpty
          ? null
          : () => getIt<SignatureBloc>().add(SignatureEvent.scan(apps.map((a) => a.packageName).toList())),
    );
  }
}
