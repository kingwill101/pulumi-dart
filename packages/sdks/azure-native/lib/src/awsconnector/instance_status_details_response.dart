// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_name_enum_value_response.dart';
import 'status_type_enum_value_response.dart';

/// Definition of InstanceStatusDetails
class const InstanceStatusDetailsResponse({
  /// &lt;p&gt;The time when a status check failed. For an instance that was launched and impaired, this is the time when the instance was launched.&lt;/p&gt;
  final pulumi.Input<String?>? impairedSince,

  /// &lt;p&gt;The type of instance status.&lt;/p&gt;
  final pulumi.Input<StatusNameEnumValueResponse?>? name,

  /// &lt;p&gt;The status.&lt;/p&gt;
  final pulumi.Input<StatusTypeEnumValueResponse?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'impairedSince': ?impairedSince,
      'name':
          ?pulumi.Input.mapOptionalInputValue<
            StatusNameEnumValueResponse,
            Map<String, dynamic>
          >(name, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            StatusTypeEnumValueResponse,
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
        StatusNameEnumValueResponse.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        StatusTypeEnumValueResponse.fromMap,
      ),
    );
  }
}
