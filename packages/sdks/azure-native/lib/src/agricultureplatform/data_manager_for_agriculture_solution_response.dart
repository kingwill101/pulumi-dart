// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'market_place_offer_details_response.dart';

/// Data Manager for Agriculture solution.
class const DataManagerForAgricultureSolutionResponse({
  /// Entra application Id used to access azure data manager for agriculture instance.
  required final pulumi.Input<String>
  accessAzureDataManagerForAgricultureApplicationId,

  /// Entra application name used to access azure data manager for agriculture instance.
  required final pulumi.Input<String>
  accessAzureDataManagerForAgricultureApplicationName,

  /// Data access scopes.
  required final pulumi.Input<List<String>> dataAccessScopes,

  /// Whether solution inference will validate input.
  required final pulumi.Input<bool> isValidateInput,

  /// Marketplace offer details.
  required final pulumi.Input<MarketPlaceOfferDetailsResponse>
  marketPlaceOfferDetails,

  /// Partner Id.
  required final pulumi.Input<String> partnerId,

  /// Partner tenant Id.
  required final pulumi.Input<String> partnerTenantId,

  /// Saas application Id.
  required final pulumi.Input<String> saasApplicationId,

  /// Solution Id.
  required final pulumi.Input<String> solutionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessAzureDataManagerForAgricultureApplicationId':
          accessAzureDataManagerForAgricultureApplicationId,
      'accessAzureDataManagerForAgricultureApplicationName':
          accessAzureDataManagerForAgricultureApplicationName,
      'dataAccessScopes': dataAccessScopes,
      'isValidateInput': isValidateInput,
      'marketPlaceOfferDetails':
          pulumi.Input.mapInputValue<
            MarketPlaceOfferDetailsResponse,
            Map<String, dynamic>
          >(marketPlaceOfferDetails, (value) => value.toMap()),
      'partnerId': partnerId,
      'partnerTenantId': partnerTenantId,
      'saasApplicationId': saasApplicationId,
      'solutionId': solutionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessAzureDataManagerForAgricultureApplicationId: pulumi.decodeInput(
        map['accessAzureDataManagerForAgricultureApplicationId'],
        pulumi.decodeString,
      ),
      accessAzureDataManagerForAgricultureApplicationName: pulumi.decodeInput(
        map['accessAzureDataManagerForAgricultureApplicationName'],
        pulumi.decodeString,
      ),
      dataAccessScopes: pulumi.decodeInput(
        map['dataAccessScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isValidateInput: pulumi.decodeInput(
        map['isValidateInput'],
        pulumi.decodeBool,
      ),
      marketPlaceOfferDetails: pulumi.decodeObjectInput(
        map['marketPlaceOfferDetails'],
        MarketPlaceOfferDetailsResponse.fromMap,
      ),
      partnerId: pulumi.decodeInput(map['partnerId'], pulumi.decodeString),
      partnerTenantId: pulumi.decodeInput(
        map['partnerTenantId'],
        pulumi.decodeString,
      ),
      saasApplicationId: pulumi.decodeInput(
        map['saasApplicationId'],
        pulumi.decodeString,
      ),
      solutionId: pulumi.decodeInput(map['solutionId'], pulumi.decodeString),
    );
  }
}
