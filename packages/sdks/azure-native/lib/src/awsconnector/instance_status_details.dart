// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_name_enum_value.dart';
import 'status_type_enum_value.dart';

/// Definition of InstanceStatusDetails
class const InstanceStatusDetails({
  /// &lt;p&gt;The time when a status check failed. For an instance that was launched and impaired, this is the time when the instance was launched.&lt;/p&gt;
  final pulumi.Input<String?>? impairedSince,

  /// &lt;p&gt;The type of instance status.&lt;/p&gt;
  final pulumi.Input<StatusNameEnumValue?>? name,

  /// &lt;p&gt;The status.&lt;/p&gt;
  final pulumi.Input<StatusTypeEnumValue?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'impairedSince': ?impairedSince,
      'name':
          ?pulumi.Input.mapOptionalInputValue<
            StatusNameEnumValue,
            Map<String, dynamic>
          >(name, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            StatusTypeEnumValue,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      impairedSince: pulumi.decodeOptionalInput(
        map['impairedSince'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalObjectInput(
        map['name'],
        StatusNameEnumValue.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        StatusTypeEnumValue.fromMap,
      ),
    );
  }
}
