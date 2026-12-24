// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_task_source_trigger_authentication.dart';

class const RegistryTaskSourceTrigger({
  /// A `authentication` block as defined above.
  final pulumi.Input<RegistryTaskSourceTriggerAuthentication?>? authentication,

  /// The branch name of the source code.
  final pulumi.Input<String?>? branch,

  /// Should the trigger be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Specifies a list of source events corresponding to the trigger. Possible values are `commit` and `pullrequest`.
  required final pulumi.Input<List<String>> events,

  /// The name which should be used for this trigger.
  required final pulumi.Input<String> name,

  /// The full URL to the source code repository.
  required final pulumi.Input<String> repositoryUrl,

  /// The type of the source control service. Possible values are `Github` and `VisualStudioTeamService`.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryTaskSourceTriggerAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'branch': ?branch,
      'enabled': ?enabled,
      'events': events,
      'name': name,
      'repositoryUrl': repositoryUrl,
      'sourceType': sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        RegistryTaskSourceTriggerAuthentication.fromMap,
      ),
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      events: pulumi.decodeInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      repositoryUrl: pulumi.decodeInput(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
