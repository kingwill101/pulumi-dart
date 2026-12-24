// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chaos_get_private_access_args_doc}
/// Arguments for getPrivateAccess.
/// {@endtemplate}
/// {@macro pulumi_chaos_get_private_access_args_doc}
class const GetPrivateAccessArgs({
  /// The name of the private access resource that is being created. Supported characters for the name are a-z, A-Z, 0-9, _ and -. The maximum name length is 80 characters.
  required final pulumi.Input<String> privateAccessName,

  /// String that represents an Azure resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateAccessName': privateAccessName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateAccessName: pulumi.decodeInput(
        map['privateAccessName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
