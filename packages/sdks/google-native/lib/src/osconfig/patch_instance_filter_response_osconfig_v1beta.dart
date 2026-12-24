// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'patch_instance_filter_group_label_response_osconfig_v1beta.dart';

/// A filter to target VM instances for patching. The targeted VMs must meet all criteria specified. So if both labels and zones are specified, the patch job targets only VMs with those labels and in those zones.
class const PatchInstanceFilterResponseOsconfigV1beta({
  /// Target all VM instances in the project. If true, no other criteria is permitted.
  required final pulumi.Input<bool> all,

  /// Targets VM instances matching at least one of these label sets. This allows targeting of disparate groups, for example "env=prod or env=staging".
  required final pulumi.Input<
    List<PatchInstanceFilterGroupLabelResponseOsconfigV1beta>
  >
  groupLabels,

  /// Targets VMs whose name starts with one of these prefixes. Similar to labels, this is another way to group VMs when targeting configs, for example prefix="prod-".
  required final pulumi.Input<List<String>> instanceNamePrefixes,

  /// Targets any of the VM instances specified. Instances are specified by their URI in the form `zones/[ZONE]/instances/[INSTANCE_NAME]`, `projects/[PROJECT_ID]/zones/[ZONE]/instances/[INSTANCE_NAME]`, or `https://www.googleapis.com/compute/v1/projects/[PROJECT_ID]/zones/[ZONE]/instances/[INSTANCE_NAME]`
  required final pulumi.Input<List<String>> instances,

  /// Targets VM instances in ANY of these zones. Leave empty to target VM instances in any zone.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'all': all,
      'groupLabels':
          pulumi.Input.mapInputValue<
            List<PatchInstanceFilterGroupLabelResponseOsconfigV1beta>,
            List<Map<String, dynamic>>
          >(
            groupLabels,
            (value) =>
                pulumi.Input.encodeList<
                  PatchInstanceFilterGroupLabelResponseOsconfigV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceNamePrefixes': instanceNamePrefixes,
      'instances': instances,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeInput(map['all'], pulumi.decodeBool),
      groupLabels: pulumi.decodeInput(
        map['groupLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          PatchInstanceFilterGroupLabelResponseOsconfigV1beta.fromMap,
        ),
      ),
      instanceNamePrefixes: pulumi.decodeInput(
        map['instanceNamePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instances: pulumi.decodeInput(
        map['instances'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
