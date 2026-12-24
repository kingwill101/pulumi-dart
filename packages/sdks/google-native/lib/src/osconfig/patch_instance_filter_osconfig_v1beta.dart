// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'patch_instance_filter_group_label_osconfig_v1beta.dart';

/// A filter to target VM instances for patching. The targeted VMs must meet all criteria specified. So if both labels and zones are specified, the patch job targets only VMs with those labels and in those zones.
class const PatchInstanceFilterOsconfigV1beta({
  /// Target all VM instances in the project. If true, no other criteria is permitted.
  final pulumi.Input<bool?>? all,

  /// Targets VM instances matching at least one of these label sets. This allows targeting of disparate groups, for example "env=prod or env=staging".
  final pulumi.Input<List<PatchInstanceFilterGroupLabelOsconfigV1beta>?>?
  groupLabels,

  /// Targets VMs whose name starts with one of these prefixes. Similar to labels, this is another way to group VMs when targeting configs, for example prefix="prod-".
  final pulumi.Input<List<String>?>? instanceNamePrefixes,

  /// Targets any of the VM instances specified. Instances are specified by their URI in the form `zones/[ZONE]/instances/[INSTANCE_NAME]`, `projects/[PROJECT_ID]/zones/[ZONE]/instances/[INSTANCE_NAME]`, or `https://www.googleapis.com/compute/v1/projects/[PROJECT_ID]/zones/[ZONE]/instances/[INSTANCE_NAME]`
  final pulumi.Input<List<String>?>? instances,

  /// Targets VM instances in ANY of these zones. Leave empty to target VM instances in any zone.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'all': ?all,
      'groupLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<PatchInstanceFilterGroupLabelOsconfigV1beta>,
            List<Map<String, dynamic>>
          >(
            groupLabels,
            (value) =>
                pulumi.Input.encodeList<
                  PatchInstanceFilterGroupLabelOsconfigV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceNamePrefixes': ?instanceNamePrefixes,
      'instances': ?instances,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeOptionalInput(map['all'], pulumi.decodeBool),
      groupLabels: pulumi.decodeOptionalInput(
        map['groupLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          PatchInstanceFilterGroupLabelOsconfigV1beta.fromMap,
        ),
      ),
      instanceNamePrefixes: pulumi.decodeOptionalInput(
        map['instanceNamePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
