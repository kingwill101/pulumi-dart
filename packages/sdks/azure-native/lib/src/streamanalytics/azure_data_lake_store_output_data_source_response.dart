// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an Azure Data Lake Store output data source.
class const AzureDataLakeStoreOutputDataSourceResponse({
  /// The name of the Azure Data Lake Store account. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? accountName,

  /// Authentication Mode.
  final pulumi.Input<String?>? authenticationMode,

  /// The date format. Wherever {date} appears in filePathPrefix, the value of this property is used as the date format instead.
  final pulumi.Input<String?>? dateFormat,

  /// The location of the file to which the output should be written to. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? filePathPrefix,

  /// A refresh token that can be used to obtain a valid access token that can then be used to authenticate with the data source. A valid refresh token is currently only obtainable via the Azure Portal. It is recommended to put a dummy string value here when creating the data source and then going to the Azure Portal to authenticate the data source which will update this property with a valid refresh token. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? refreshToken,

  /// The tenant id of the user used to obtain the refresh token. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? tenantId,

  /// The time format. Wherever {time} appears in filePathPrefix, the value of this property is used as the time format instead.
  final pulumi.Input<String?>? timeFormat,

  /// The user display name of the user that was used to obtain the refresh token. Use this property to help remember which user was used to obtain the refresh token.
  final pulumi.Input<String?>? tokenUserDisplayName,

  /// The user principal name (UPN) of the user that was used to obtain the refresh token. Use this property to help remember which user was used to obtain the refresh token.
  final pulumi.Input<String?>? tokenUserPrincipalName,

  /// Indicates the type of data source output will be written to. Required on PUT (CreateOrReplace) requests.
  /// Expected value is 'Microsoft.DataLake/Accounts'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'authenticationMode': ?authenticationMode,
      'dateFormat': ?dateFormat,
      'filePathPrefix': ?filePathPrefix,
      'refreshToken': ?refreshToken,
      'tenantId': ?tenantId,
      'timeFormat': ?timeFormat,
      'tokenUserDisplayName': ?tokenUserDisplayName,
      'tokenUserPrincipalName': ?tokenUserPrincipalName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      dateFormat: pulumi.decodeOptionalInput(
        map['dateFormat'],
        pulumi.decodeString,
      ),
      filePathPrefix: pulumi.decodeOptionalInput(
        map['filePathPrefix'],
        pulumi.decodeString,
      ),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      timeFormat: pulumi.decodeOptionalInput(
        map['timeFormat'],
        pulumi.decodeString,
      ),
      tokenUserDisplayName: pulumi.decodeOptionalInput(
        map['tokenUserDisplayName'],
        pulumi.decodeString,
      ),
      tokenUserPrincipalName: pulumi.decodeOptionalInput(
        map['tokenUserPrincipalName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
