// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_aggregator_account_aggregation_source.dart';
import 'configuration_aggregator_organization_aggregation_source.dart';

/// {@template pulumi_cfg_configuration_aggregator_configuration_aggregator_args_doc}
/// The set of arguments for ConfigurationAggregator.
/// {@endtemplate}
/// {@macro pulumi_cfg_configuration_aggregator_configuration_aggregator_args_doc}
class const ConfigurationAggregatorArgs({
  /// The account(s) to aggregate config data from as documented below.
  final pulumi.Input<ConfigurationAggregatorAccountAggregationSource?>?
  accountAggregationSource,

  /// The name of the configuration aggregator.
  final pulumi.Input<String?>? name,

  /// The organization to aggregate config data from as documented below.
  final pulumi.Input<ConfigurationAggregatorOrganizationAggregationSource?>?
  organizationAggregationSource,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// Either `accountAggregationSource` or `organizationAggregationSource` must be specified.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountAggregationSource':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationAggregatorAccountAggregationSource,
            Map<String, dynamic>
          >(accountAggregationSource, (value) => value.toMap()),
      'name': ?name,
      'organizationAggregationSource':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationAggregatorOrganizationAggregationSource,
            Map<String, dynamic>
          >(organizationAggregationSource, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountAggregationSource: pulumi.decodeOptionalObjectInput(
        map['accountAggregationSource'],
        ConfigurationAggregatorAccountAggregationSource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationAggregationSource: pulumi.decodeOptionalObjectInput(
        map['organizationAggregationSource'],
        ConfigurationAggregatorOrganizationAggregationSource.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
