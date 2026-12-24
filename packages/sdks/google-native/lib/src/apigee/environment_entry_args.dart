// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_environment_entry_args_doc}
/// The set of arguments for EnvironmentEntry.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_environment_entry_args_doc}
class const EnvironmentEntryArgs({
  required final pulumi.Input<String> environmentId,
  required final pulumi.Input<String> keyvaluemapId,

  /// Resource URI that can be used to identify the scope of the key value map entries.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Data or payload that is being retrieved and associated with the unique key.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': environmentId,
      'keyvaluemapId': keyvaluemapId,
      'name': ?name,
      'organizationId': organizationId,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      keyvaluemapId: pulumi.decodeInput(
        map['keyvaluemapId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
