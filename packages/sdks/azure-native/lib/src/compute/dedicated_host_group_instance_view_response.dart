// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dedicated_host_instance_view_with_name_response.dart';

class const DedicatedHostGroupInstanceViewResponse({
  /// List of instance view of the dedicated hosts under the dedicated host group.
  final pulumi.Input<List<DedicatedHostInstanceViewWithNameResponse>?>? hosts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<DedicatedHostInstanceViewWithNameResponse>,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  DedicatedHostInstanceViewWithNameResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(
          value,
          DedicatedHostInstanceViewWithNameResponse.fromMap,
        ),
      ),
    );
  }
}
