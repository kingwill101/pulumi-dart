// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'folder_kaj_policy_config_default_key_access_justification_policy.dart';

/// {@template pulumi_kms_folder_kaj_policy_config_folder_kaj_policy_config_args_doc}
/// The set of arguments for FolderKajPolicyConfig.
/// {@endtemplate}
/// {@macro pulumi_kms_folder_kaj_policy_config_folder_kaj_policy_config_args_doc}
class const FolderKajPolicyConfigArgs({
  /// The default key access justification policy used when a CryptoKey is
  /// created in this folder. This is only used when a Key Access Justifications
  /// policy is not provided in the CreateCryptoKeyRequest.
  /// Structure is documented below.
  final pulumi.Input<FolderKajPolicyConfigDefaultKeyAccessJustificationPolicy?>?
  defaultKeyAccessJustificationPolicy,

  /// The numeric folder number for which to retrieve config.
  required final pulumi.Input<String> folder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultKeyAccessJustificationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            FolderKajPolicyConfigDefaultKeyAccessJustificationPolicy,
            Map<String, dynamic>
          >(defaultKeyAccessJustificationPolicy, (value) => value.toMap()),
      'folder': folder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultKeyAccessJustificationPolicy: pulumi.decodeOptionalObjectInput(
        map['defaultKeyAccessJustificationPolicy'],
        FolderKajPolicyConfigDefaultKeyAccessJustificationPolicy.fromMap,
      ),
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
    );
  }
}
