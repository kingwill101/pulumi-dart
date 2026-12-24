// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwareengine_get_nsx_credentials_get_nsx_credentials_args_doc}
/// Arguments for getNsxCredentials.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_get_nsx_credentials_get_nsx_credentials_args_doc}
class const GetNsxCredentialsArgs({
  /// The resource name of the private cloud which contains the NSX.
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parent': parent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(parent: pulumi.decodeInput(map['parent'], pulumi.decodeString));
  }
}
