// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'company_info.dart';

/// User Information to be passed to partners.
class const UserInfo({
  /// Company information of the user to be passed to partners.
  final pulumi.Input<CompanyInfo?>? companyInfo,

  /// Company name of the user
  final pulumi.Input<String?>? companyName,

  /// Email of the user used by Elastic for contacting them if needed
  final pulumi.Input<String?>? emailAddress,

  /// First name of the user
  final pulumi.Input<String?>? firstName,

  /// Last name of the user
  final pulumi.Input<String?>? lastName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'companyInfo':
          ?pulumi.Input.mapOptionalInputValue<
            CompanyInfo,
            Map<String, dynamic>
          >(companyInfo, (value) => value.toMap()),
      'companyName': ?companyName,
      'emailAddress': ?emailAddress,
      'firstName': ?firstName,
      'lastName': ?lastName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      companyInfo: pulumi.decodeOptionalObjectInput(
        map['companyInfo'],
        CompanyInfo.fromMap,
      ),
      companyName: pulumi.decodeOptionalInput(
        map['companyName'],
        pulumi.decodeString,
      ),
      emailAddress: pulumi.decodeOptionalInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
    );
  }
}
