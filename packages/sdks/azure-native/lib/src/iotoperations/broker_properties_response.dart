// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_settings_response.dart';
import 'broker_diagnostics_response.dart';
import 'cardinality_response.dart';
import 'disk_backed_message_buffer_response.dart';
import 'generate_resource_limits_response.dart';

/// Broker Resource properties
class BrokerPropertiesResponse {
  /// Advanced settings of Broker.
  final pulumi.Input<AdvancedSettingsResponse?>? advanced;

  /// The cardinality details of the broker.
  final pulumi.Input<CardinalityResponse?>? cardinality;

  /// Spec defines the desired identities of Broker diagnostics settings.
  final pulumi.Input<BrokerDiagnosticsResponse?>? diagnostics;

  /// Settings of Disk Backed Message Buffer.
  final pulumi.Input<DiskBackedMessageBufferResponse?>? diskBackedMessageBuffer;

  /// This setting controls whether Kubernetes CPU resource limits are requested. Increasing the number of replicas or workers proportionally increases the amount of CPU resources requested. If this setting is enabled and there are insufficient CPU resources, an error will be emitted.
  final pulumi.Input<GenerateResourceLimitsResponse?>? generateResourceLimits;

  /// Memory profile of Broker.
  final pulumi.Input<String?>? memoryProfile;

  /// The status of the last operation.
  final pulumi.Input<String> provisioningState;

  /// Creates a new [BrokerPropertiesResponse].
  /// [advanced] Advanced settings of Broker.
  /// [cardinality] The cardinality details of the broker.
  /// [diagnostics] Spec defines the desired identities of Broker diagnostics settings.
  /// [diskBackedMessageBuffer] Settings of Disk Backed Message Buffer.
  /// [generateResourceLimits] This setting controls whether Kubernetes CPU resource limits are requested. Increasing the number of replicas or workers proportionally increases the amount of CPU resources requested. If this setting is enabled and there are insufficient CPU resources, an error will be emitted.
  /// [memoryProfile] Memory profile of Broker.
  /// [provisioningState] The status of the last operation.
  new({
    this.advanced,
    this.cardinality,
    this.diagnostics,
    this.diskBackedMessageBuffer,
    this.generateResourceLimits,
    pulumi.Input<String?>? memoryProfile,
    required this.provisioningState,
  }) : memoryProfile = memoryProfile ?? pulumi.Input.fromValue('Medium');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advanced':
          ?pulumi.Input.mapOptionalInputValue<
            AdvancedSettingsResponse,
            Map<String, dynamic>
          >(advanced, (value) => value.toMap()),
      'cardinality':
          ?pulumi.Input.mapOptionalInputValue<
            CardinalityResponse,
            Map<String, dynamic>
          >(cardinality, (value) => value.toMap()),
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerDiagnosticsResponse,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'diskBackedMessageBuffer':
          ?pulumi.Input.mapOptionalInputValue<
            DiskBackedMessageBufferResponse,
            Map<String, dynamic>
          >(diskBackedMessageBuffer, (value) => value.toMap()),
      'generateResourceLimits':
          ?pulumi.Input.mapOptionalInputValue<
            GenerateResourceLimitsResponse,
            Map<String, dynamic>
          >(generateResourceLimits, (value) => value.toMap()),
      'memoryProfile': ?memoryProfile,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advanced: pulumi.decodeOptionalObjectInput(
        map['advanced'],
        AdvancedSettingsResponse.fromMap,
      ),
      cardinality: pulumi.decodeOptionalObjectInput(
        map['cardinality'],
        CardinalityResponse.fromMap,
      ),
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        BrokerDiagnosticsResponse.fromMap,
      ),
      diskBackedMessageBuffer: pulumi.decodeOptionalObjectInput(
        map['diskBackedMessageBuffer'],
        DiskBackedMessageBufferResponse.fromMap,
      ),
      generateResourceLimits: pulumi.decodeOptionalObjectInput(
        map['generateResourceLimits'],
        GenerateResourceLimitsResponse.fromMap,
      ),
      memoryProfile: pulumi.decodeOptionalInput(
        map['memoryProfile'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
