// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_environment_entry_args_doc}
/// Arguments for getEnvironmentEntry.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_environment_entry_args_doc}
class const GetEnvironmentEntryArgs({
  required final pulumi.Input<String> entryId,
  required final pulumi.Input<String> environmentId,
  required final pulumi.Input<String> keyvaluemapId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entryId': entryId,
      'environmentId': environmentId,
      'keyvaluemapId': keyvaluemapId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entryId: pulumi.decodeInput(map['entryId'], pulumi.decodeString),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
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
