// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_share_args_doc}
/// The set of arguments for Share.
/// {@endtemplate}
/// {@macro pulumi_datashare_share_args_doc}
class const ShareArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// Share description.
  final pulumi.Input<String?>? description,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Share kind.
  final pulumi.Input<dynamic>? shareKind,

  /// The name of the share.
  final pulumi.Input<String?>? shareName,

  /// Share terms.
  final pulumi.Input<String?>? terms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'description': ?description,
      'resourceGroupName': resourceGroupName,
      'shareKind': ?shareKind,
      'shareName': ?shareName,
      'terms': ?terms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareKind: pulumi.decodeOptionalInput(map['shareKind'], (value) => value),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
      terms: pulumi.decodeOptionalInput(map['terms'], pulumi.decodeString),
    );
  }
}
