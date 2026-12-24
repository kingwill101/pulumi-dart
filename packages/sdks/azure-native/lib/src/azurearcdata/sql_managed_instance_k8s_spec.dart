// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'k8s_scheduling.dart';
import 'k8s_security.dart';
import 'k8s_settings.dart';

/// The kubernetes spec information.
class const SqlManagedInstanceK8sSpec({
  /// This option specifies the number of SQL Managed Instance replicas that will be deployed in your Kubernetes cluster for high availability purposes. If sku.tier is BusinessCritical, allowed values are '2' or '3' with default of '3'. If sku.tier is GeneralPurpose, replicas must be '1'.
  final pulumi.Input<int?>? replicas,

  /// The kubernetes scheduling information.
  final pulumi.Input<K8sScheduling?>? scheduling,

  /// The kubernetes security information.
  final pulumi.Input<K8sSecurity?>? security,

  /// The kubernetes settings information.
  final pulumi.Input<K8sSettings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas': ?replicas,
      'scheduling':
          ?pulumi.Input.mapOptionalInputValue<
            K8sScheduling,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'security':
          ?pulumi.Input.mapOptionalInputValue<
            K8sSecurity,
            Map<String, dynamic>
          >(security, (value) => value.toMap()),
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            K8sSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      scheduling: pulumi.decodeOptionalObjectInput(
        map['scheduling'],
        K8sScheduling.fromMap,
      ),
      security: pulumi.decodeOptionalObjectInput(
        map['security'],
        K8sSecurity.fromMap,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        K8sSettings.fromMap,
      ),
    );
  }
}
