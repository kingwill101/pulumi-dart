// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experience_configuration_content_source_configuration.dart';
import 'experience_configuration_user_identity_configuration.dart';

class const ExperienceConfiguration({
  /// Identifiers of your data sources and FAQs. Or, you can specify that you want to use documents indexed via the `BatchPutDocument API`. The provider will only perform drift detection of its value when present in a configuration. Detailed below.
  final pulumi.Input<ExperienceConfigurationContentSourceConfiguration?>?
  contentSourceConfiguration,

  /// AWS SSO field name that contains the identifiers of your users, such as their emails. Detailed below.
  final pulumi.Input<ExperienceConfigurationUserIdentityConfiguration?>?
  userIdentityConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentSourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ExperienceConfigurationContentSourceConfiguration,
            Map<String, dynamic>
          >(contentSourceConfiguration, (value) => value.toMap()),
      'userIdentityConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ExperienceConfigurationUserIdentityConfiguration,
            Map<String, dynamic>
          >(userIdentityConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentSourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['contentSourceConfiguration'],
        ExperienceConfigurationContentSourceConfiguration.fromMap,
      ),
      userIdentityConfiguration: pulumi.decodeOptionalObjectInput(
        map['userIdentityConfiguration'],
        ExperienceConfigurationUserIdentityConfiguration.fromMap,
      ),
    );
  }
}
