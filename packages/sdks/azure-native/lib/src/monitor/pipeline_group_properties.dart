// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exporter.dart';
import 'networking_configuration.dart';
import 'processor.dart';
import 'receiver.dart';
import 'service.dart';

/// Properties that need to be specified to create a new pipeline group instance.
class const PipelineGroupProperties({
  /// The exporters specified for a pipeline group instance.
  required final pulumi.Input<List<Exporter>> exporters,

  /// Networking configurations for the pipeline group instance.
  final pulumi.Input<List<NetworkingConfiguration>?>? networkingConfigurations,

  /// The processors specified for a pipeline group instance.
  required final pulumi.Input<List<Processor>> processors,

  /// The receivers specified for a pipeline group instance.
  required final pulumi.Input<List<Receiver>> receivers,

  /// Defines the amount of replicas of the pipeline group instance.
  final pulumi.Input<int?>? replicas,

  /// The service section for a given pipeline group instance.
  required final pulumi.Input<Service> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exporters':
          pulumi
              .Input.mapInputValue<List<Exporter>, List<Map<String, dynamic>>>(
            exporters,
            (value) => pulumi.Input.encodeList<Exporter, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'networkingConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkingConfiguration>,
            List<Map<String, dynamic>>
          >(
            networkingConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkingConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processors':
          pulumi
              .Input.mapInputValue<List<Processor>, List<Map<String, dynamic>>>(
            processors,
            (value) => pulumi.Input.encodeList<Processor, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'receivers':
          pulumi
              .Input.mapInputValue<List<Receiver>, List<Map<String, dynamic>>>(
            receivers,
            (value) => pulumi.Input.encodeList<Receiver, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'replicas': ?replicas,
      'service': pulumi.Input.mapInputValue<Service, Map<String, dynamic>>(
        service,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exporters: pulumi.decodeInput(
        map['exporters'],
        (value) => pulumi.decodeObjectList(value, Exporter.fromMap),
      ),
      networkingConfigurations: pulumi.decodeOptionalInput(
        map['networkingConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkingConfiguration.fromMap),
      ),
      processors: pulumi.decodeInput(
        map['processors'],
        (value) => pulumi.decodeObjectList(value, Processor.fromMap),
      ),
      receivers: pulumi.decodeInput(
        map['receivers'],
        (value) => pulumi.decodeObjectList(value, Receiver.fromMap),
      ),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      service: pulumi.decodeObjectInput(map['service'], Service.fromMap),
    );
  }
}
