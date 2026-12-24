// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_grant_scoped_action_resource.dart';

class const AccessGrantScopedAction({
  /// 1-50 actions this group applies to, each in `vendor-code:Action` form, for example `cloudwatch:GetRecords`. Wildcards are not permitted.
  required final pulumi.Input<List<String>> actions,

  /// Resource scope constraining these actions to specific resources. Up to 10 blocks. See below.
  final pulumi.Input<List<AccessGrantScopedActionResource>?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessGrantScopedActionResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  AccessGrantScopedActionResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessGrantScopedActionResource.fromMap,
        ),
      ),
    );
  }
}
