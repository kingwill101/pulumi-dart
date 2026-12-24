// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The api properties for special APIs.
class const ApiPropertiesResponse({
  /// (Metrics Advisor Only) The Azure AD Client Id (Application Id).
  final pulumi.Input<String?>? aadClientId,

  /// (Metrics Advisor Only) The Azure AD Tenant Id.
  final pulumi.Input<String?>? aadTenantId,

  /// (Personalization Only) The flag to enable statistics of Bing Search.
  final pulumi.Input<String?>? eventHubConnectionString,

  /// (QnAMaker Only) The Azure Search endpoint id of QnAMaker.
  final pulumi.Input<String?>? qnaAzureSearchEndpointId,

  /// (QnAMaker Only) The Azure Search endpoint key of QnAMaker.
  final pulumi.Input<String?>? qnaAzureSearchEndpointKey,

  /// (QnAMaker Only) The runtime endpoint of QnAMaker.
  final pulumi.Input<String?>? qnaRuntimeEndpoint,

  /// (Bing Search Only) The flag to enable statistics of Bing Search.
  final pulumi.Input<bool?>? statisticsEnabled,

  /// (Personalization Only) The storage account connection string.
  final pulumi.Input<String?>? storageAccountConnectionString,

  /// (Metrics Advisor Only) The super user of Metrics Advisor.
  final pulumi.Input<String?>? superUser,

  /// (Metrics Advisor Only) The website name of Metrics Advisor.
  final pulumi.Input<String?>? websiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadClientId': ?aadClientId,
      'aadTenantId': ?aadTenantId,
      'eventHubConnectionString': ?eventHubConnectionString,
      'qnaAzureSearchEndpointId': ?qnaAzureSearchEndpointId,
      'qnaAzureSearchEndpointKey': ?qnaAzureSearchEndpointKey,
      'qnaRuntimeEndpoint': ?qnaRuntimeEndpoint,
      'statisticsEnabled': ?statisticsEnabled,
      'storageAccountConnectionString': ?storageAccountConnectionString,
      'superUser': ?superUser,
      'websiteName': ?websiteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadClientId: pulumi.decodeOptionalInput(
        map['aadClientId'],
        pulumi.decodeString,
      ),
      aadTenantId: pulumi.decodeOptionalInput(
        map['aadTenantId'],
        pulumi.decodeString,
      ),
      eventHubConnectionString: pulumi.decodeOptionalInput(
        map['eventHubConnectionString'],
        pulumi.decodeString,
      ),
      qnaAzureSearchEndpointId: pulumi.decodeOptionalInput(
        map['qnaAzureSearchEndpointId'],
        pulumi.decodeString,
      ),
      qnaAzureSearchEndpointKey: pulumi.decodeOptionalInput(
        map['qnaAzureSearchEndpointKey'],
        pulumi.decodeString,
      ),
      qnaRuntimeEndpoint: pulumi.decodeOptionalInput(
        map['qnaRuntimeEndpoint'],
        pulumi.decodeString,
      ),
      statisticsEnabled: pulumi.decodeOptionalInput(
        map['statisticsEnabled'],
        pulumi.decodeBool,
      ),
      storageAccountConnectionString: pulumi.decodeOptionalInput(
        map['storageAccountConnectionString'],
        pulumi.decodeString,
      ),
      superUser: pulumi.decodeOptionalInput(
        map['superUser'],
        pulumi.decodeString,
      ),
      websiteName: pulumi.decodeOptionalInput(
        map['websiteName'],
        pulumi.decodeString,
      ),
    );
  }
}
