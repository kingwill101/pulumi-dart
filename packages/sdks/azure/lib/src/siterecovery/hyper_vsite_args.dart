// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_siterecovery_hyper_vsite_hyper_vsite_args_doc}
/// The set of arguments for HyperVSite.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_hyper_vsite_hyper_vsite_args_doc}
class const HyperVSiteArgs({
  /// The name which should be used for this Recovery Service. Changing this forces a new Site to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Recovery Services Vault where the Site created. Changing this forces a new Site to be created.
  required final pulumi.Input<String> recoveryVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'recoveryVaultId': recoveryVaultId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryVaultId: pulumi.decodeInput(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}
