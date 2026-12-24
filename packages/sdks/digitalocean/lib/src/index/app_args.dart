// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_dedicated_ip.dart';
import 'app_spec.dart';

/// {@template pulumi_index_app_app_args_doc}
/// The set of arguments for App.
/// {@endtemplate}
/// {@macro pulumi_index_app_app_args_doc}
class const AppArgs({
  /// The dedicated egress IP addresses associated with the app.
  final pulumi.Input<List<AppDedicatedIp>?>? dedicatedIps,

  /// (Optional) Controls how many deployments are requested per API page when listing deployments during create/update waits. Defaults to `20`. Reduce this value (for example `5`) if you experience API timeouts when listing deployments.
  final pulumi.Input<int?>? deploymentPerPage,

  /// The ID of the project that the app is assigned to.
  ///
  /// A spec can contain multiple components.
  ///
  /// A `service` can contain:
  final pulumi.Input<String?>? projectId,

  /// A DigitalOcean App spec describing the app.
  final pulumi.Input<AppSpec?>? spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppDedicatedIp>,
            List<Map<String, dynamic>>
          >(
            dedicatedIps,
            (value) =>
                pulumi.Input.encodeList<AppDedicatedIp, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'deploymentPerPage': ?deploymentPerPage,
      'projectId': ?projectId,
      'spec':
          ?pulumi.Input.mapOptionalInputValue<AppSpec, Map<String, dynamic>>(
            spec,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedIps: pulumi.decodeOptionalInput(
        map['dedicatedIps'],
        (value) => pulumi.decodeObjectList(value, AppDedicatedIp.fromMap),
      ),
      deploymentPerPage: pulumi.decodeOptionalInput(
        map['deploymentPerPage'],
        pulumi.decodeInt,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      spec: pulumi.decodeOptionalObjectInput(map['spec'], AppSpec.fromMap),
    );
  }
}
