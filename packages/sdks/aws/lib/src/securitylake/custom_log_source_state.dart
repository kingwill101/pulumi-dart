// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_log_source_attribute.dart';
import 'custom_log_source_configuration.dart';
import 'custom_log_source_provider_detail.dart';

/// Input properties used for looking up and filtering CustomLogSource resources.
class const CustomLogSourceState({
  /// The attributes of a third-party custom source.
  final pulumi.Input<List<CustomLogSourceAttribute>?>? attributes,

  /// The configuration for the third-party custom source.
  final pulumi.Input<CustomLogSourceConfiguration?>? configuration,

  /// The Open Cybersecurity Schema Framework (OCSF) event classes which describes the type of data that the custom source will send to Security Lake.
  final pulumi.Input<List<String>?>? eventClasses,

  /// The details of the log provider for a third-party custom source.
  final pulumi.Input<List<CustomLogSourceProviderDetail>?>? providerDetails,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specify the name for a third-party custom source.
  /// This must be a Regionally unique value.
  /// Has a maximum length of 20.
  final pulumi.Input<String?>? sourceName,

  /// Specify the source version for the third-party custom source, to limit log collection to a specific version of custom data source.
  final pulumi.Input<String?>? sourceVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomLogSourceAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  CustomLogSourceAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            CustomLogSourceConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'eventClasses': ?eventClasses,
      'providerDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomLogSourceProviderDetail>,
            List<Map<String, dynamic>>
          >(
            providerDetails,
            (value) =>
                pulumi.Input.encodeList<
                  CustomLogSourceProviderDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'sourceName': ?sourceName,
      'sourceVersion': ?sourceVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) =>
            pulumi.decodeObjectList(value, CustomLogSourceAttribute.fromMap),
      ),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        CustomLogSourceConfiguration.fromMap,
      ),
      eventClasses: pulumi.decodeOptionalInput(
        map['eventClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providerDetails: pulumi.decodeOptionalInput(
        map['providerDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomLogSourceProviderDetail.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceName: pulumi.decodeOptionalInput(
        map['sourceName'],
        pulumi.decodeString,
      ),
      sourceVersion: pulumi.decodeOptionalInput(
        map['sourceVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
