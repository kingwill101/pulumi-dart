// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_entry_args_doc}
/// Arguments for getEntry.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_entry_args_doc}
class const GetEntryArgs({
  required final pulumi.Input<String> apiId,
  required final pulumi.Input<String> entryId,
  required final pulumi.Input<String> keyvaluemapId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'entryId': entryId,
      'keyvaluemapId': keyvaluemapId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      entryId: pulumi.decodeInput(map['entryId'], pulumi.decodeString),
      keyvaluemapId: pulumi.decodeInput(
        map['keyvaluemapId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
