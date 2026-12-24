// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_dedicated_ip.dart';

/// {@template pulumi_index_get_app_get_app_args_doc}
/// Arguments for getApp.
/// {@endtemplate}
/// {@macro pulumi_index_get_app_get_app_args_doc}
class const GetAppArgs({
  /// The ID of the app to retrieve information about.
  required final pulumi.Input<String> appId,

  /// A list of dedicated egress IP addresses associated with the app.
  final pulumi.Input<List<GetAppDedicatedIp>?>? dedicatedIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'dedicatedIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppDedicatedIp>,
            List<Map<String, dynamic>>
          >(
            dedicatedIps,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppDedicatedIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      dedicatedIps: pulumi.decodeOptionalInput(
        map['dedicatedIps'],
        (value) => pulumi.decodeObjectList(value, GetAppDedicatedIp.fromMap),
      ),
    );
  }
}
