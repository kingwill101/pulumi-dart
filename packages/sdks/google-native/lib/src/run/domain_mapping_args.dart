// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_mapping_spec.dart';
import 'object_meta.dart';

/// {@template pulumi_run_v1_domain_mapping_args_doc}
/// The set of arguments for DomainMapping.
/// {@endtemplate}
/// {@macro pulumi_run_v1_domain_mapping_args_doc}
class const DomainMappingArgs({
  /// The API version for this call such as "domains.cloudrun.com/v1".
  final pulumi.Input<String?>? apiVersion,

  /// Indicates that the server should validate the request and populate default values without persisting the request. Supported values: `all`
  final pulumi.Input<String?>? dryRun,

  /// The kind of resource, in this case "DomainMapping".
  final pulumi.Input<String?>? kind,
  final pulumi.Input<String?>? location,

  /// Metadata associated with this BuildTemplate.
  final pulumi.Input<ObjectMeta?>? metadata,
  final pulumi.Input<String?>? project,

  /// The spec for this DomainMapping.
  final pulumi.Input<DomainMappingSpec?>? spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'dryRun': ?dryRun,
      'kind': ?kind,
      'location': ?location,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<ObjectMeta, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
      'project': ?project,
      'spec':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMappingSpec,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      dryRun: pulumi.decodeOptionalInput(map['dryRun'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ObjectMeta.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      spec: pulumi.decodeOptionalObjectInput(
        map['spec'],
        DomainMappingSpec.fromMap,
      ),
    );
  }
}
