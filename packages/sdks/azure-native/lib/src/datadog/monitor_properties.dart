// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datadog_organization_properties.dart';
import 'user_info.dart';

/// Properties specific to the monitor resource.
class const MonitorProperties({
  /// Specify the Datadog organization name. In the case of linking to existing organizations, Id, ApiKey, and Applicationkey is required as well.
  final pulumi.Input<DatadogOrganizationProperties?>?
  datadogOrganizationProperties,

  /// Flag specifying if the resource monitoring is enabled or disabled.
  final pulumi.Input<dynamic>? monitoringStatus,

  /// Includes name, email and optionally, phone number. User Information can't be null.
  final pulumi.Input<UserInfo?>? userInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadogOrganizationProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DatadogOrganizationProperties,
            Map<String, dynamic>
          >(datadogOrganizationProperties, (value) => value.toMap()),
      'monitoringStatus': ?monitoringStatus,
      'userInfo':
          ?pulumi.Input.mapOptionalInputValue<UserInfo, Map<String, dynamic>>(
            userInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadogOrganizationProperties: pulumi.decodeOptionalObjectInput(
        map['datadogOrganizationProperties'],
        DatadogOrganizationProperties.fromMap,
      ),
      monitoringStatus: pulumi.decodeOptionalInput(
        map['monitoringStatus'],
        (value) => value,
      ),
      userInfo: pulumi.decodeOptionalObjectInput(
        map['userInfo'],
        UserInfo.fromMap,
      ),
    );
  }
}
