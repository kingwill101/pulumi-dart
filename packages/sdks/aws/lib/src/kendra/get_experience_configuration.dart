// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_experience_configuration_content_source_configuration.dart';
import 'get_experience_configuration_user_identity_configuration.dart';

class const GetExperienceConfiguration({
  /// Identifiers of your data sources and FAQs. This is the content you want to use for your Amazon Kendra Experience.
  required final pulumi.Input<
    List<GetExperienceConfigurationContentSourceConfiguration>
  >
  contentSourceConfigurations,

  /// AWS SSO field name that contains the identifiers of your users, such as their emails.
  required final pulumi.Input<
    List<GetExperienceConfigurationUserIdentityConfiguration>
  >
  userIdentityConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentSourceConfigurations':
          pulumi.Input.mapInputValue<
            List<GetExperienceConfigurationContentSourceConfiguration>,
            List<Map<String, dynamic>>
          >(
            contentSourceConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetExperienceConfigurationContentSourceConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userIdentityConfigurations':
          pulumi.Input.mapInputValue<
            List<GetExperienceConfigurationUserIdentityConfiguration>,
            List<Map<String, dynamic>>
          >(
            userIdentityConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetExperienceConfigurationUserIdentityConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentSourceConfigurations: pulumi.decodeInput(
        map['contentSourceConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExperienceConfigurationContentSourceConfiguration.fromMap,
        ),
      ),
      userIdentityConfigurations: pulumi.decodeInput(
        map['userIdentityConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExperienceConfigurationUserIdentityConfiguration.fromMap,
        ),
      ),
    );
  }
}
