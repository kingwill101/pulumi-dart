// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'k8s_scheduling_response.dart';
import 'k8s_security_response.dart';
import 'k8s_settings_response.dart';

/// The kubernetes spec information.
class const SqlManagedInstanceK8sSpecResponse({
  /// This option specifies the number of SQL Managed Instance replicas that will be deployed in your Kubernetes cluster for high availability purposes. If sku.tier is BusinessCritical, allowed values are '2' or '3' with default of '3'. If sku.tier is GeneralPurpose, replicas must be '1'.
  final pulumi.Input<int?>? replicas,

  /// The kubernetes scheduling information.
  final pulumi.Input<K8sSchedulingResponse?>? scheduling,

  /// The kubernetes security information.
  final pulumi.Input<K8sSecurityResponse?>? security,

  /// The kubernetes settings information.
  final pulumi.Input<K8sSettingsResponse?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas': ?replicas,
      'scheduling':
          ?pulumi.Input.mapOptionalInputValue<
            K8sSchedulingResponse,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'security':
          ?pulumi.Input.mapOptionalInputValue<
            K8sSecurityResponse,
            Map<String, dynamic>
          >(security, (value) => value.toMap()),
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            K8sSettingsResponse,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      scheduling: pulumi.decodeOptionalObjectInput(
        map['scheduling'],
        K8sSchedulingResponse.fromMap,
      ),
      security: pulumi.decodeOptionalObjectInput(
        map['security'],
        K8sSecurityResponse.fromMap,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        K8sSettingsResponse.fromMap,
      ),
    );
  }
}
