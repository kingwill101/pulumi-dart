// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_endpoint_options.dart';
import 'domain_index_field.dart';
import 'domain_scaling_parameters.dart';

/// {@template pulumi_cloudsearch_domain_domain_args_doc}
/// The set of arguments for Domain.
/// {@endtemplate}
/// {@macro pulumi_cloudsearch_domain_domain_args_doc}
class const DomainArgs({
  /// Domain endpoint options. Documented below.
  final pulumi.Input<DomainEndpointOptions?>? endpointOptions,

  /// The index fields for documents added to the domain. Documented below.
  final pulumi.Input<List<DomainIndexField>?>? indexFields,

  /// Whether or not to maintain extra instances for the domain in a second Availability Zone to ensure high availability.
  final pulumi.Input<bool?>? multiAz,

  /// The name of the CloudSearch domain.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Domain scaling parameters. Documented below.
  final pulumi.Input<DomainScalingParameters?>? scalingParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainEndpointOptions,
            Map<String, dynamic>
          >(endpointOptions, (value) => value.toMap()),
      'indexFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainIndexField>,
            List<Map<String, dynamic>>
          >(
            indexFields,
            (value) =>
                pulumi.Input.encodeList<DomainIndexField, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'multiAz': ?multiAz,
      'name': ?name,
      'region': ?region,
      'scalingParameters':
          ?pulumi.Input.mapOptionalInputValue<
            DomainScalingParameters,
            Map<String, dynamic>
          >(scalingParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointOptions: pulumi.decodeOptionalObjectInput(
        map['endpointOptions'],
        DomainEndpointOptions.fromMap,
      ),
      indexFields: pulumi.decodeOptionalInput(
        map['indexFields'],
        (value) => pulumi.decodeObjectList(value, DomainIndexField.fromMap),
      ),
      multiAz: pulumi.decodeOptionalInput(map['multiAz'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scalingParameters: pulumi.decodeOptionalObjectInput(
        map['scalingParameters'],
        DomainScalingParameters.fromMap,
      ),
    );
  }
}
