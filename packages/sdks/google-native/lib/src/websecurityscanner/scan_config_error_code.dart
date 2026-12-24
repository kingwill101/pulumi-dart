import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the reason code for a configuration failure.
enum ScanConfigErrorCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  codeUnspecified("CODE_UNSPECIFIED"),
  ok("OK"),
  internalError("INTERNAL_ERROR"),
  appengineApiBackendError("APPENGINE_API_BACKEND_ERROR"),
  appengineApiNotAccessible("APPENGINE_API_NOT_ACCESSIBLE"),
  appengineDefaultHostMissing("APPENGINE_DEFAULT_HOST_MISSING"),
  cannotUseGoogleComAccount("CANNOT_USE_GOOGLE_COM_ACCOUNT"),
  cannotUseOwnerAccount("CANNOT_USE_OWNER_ACCOUNT"),
  computeApiBackendError("COMPUTE_API_BACKEND_ERROR"),
  computeApiNotAccessible("COMPUTE_API_NOT_ACCESSIBLE"),
  customLoginUrlDoesNotBelongToCurrentProject(
    "CUSTOM_LOGIN_URL_DOES_NOT_BELONG_TO_CURRENT_PROJECT",
  ),
  customLoginUrlMalformed("CUSTOM_LOGIN_URL_MALFORMED"),
  customLoginUrlMappedToNonRoutableAddress(
    "CUSTOM_LOGIN_URL_MAPPED_TO_NON_ROUTABLE_ADDRESS",
  ),
  customLoginUrlMappedToUnreservedAddress(
    "CUSTOM_LOGIN_URL_MAPPED_TO_UNRESERVED_ADDRESS",
  ),
  customLoginUrlHasNonRoutableIpAddress(
    "CUSTOM_LOGIN_URL_HAS_NON_ROUTABLE_IP_ADDRESS",
  ),
  customLoginUrlHasUnreservedIpAddress(
    "CUSTOM_LOGIN_URL_HAS_UNRESERVED_IP_ADDRESS",
  ),
  duplicateScanName("DUPLICATE_SCAN_NAME"),
  invalidFieldValue("INVALID_FIELD_VALUE"),
  failedToAuthenticateToTarget("FAILED_TO_AUTHENTICATE_TO_TARGET"),
  findingTypeUnspecified("FINDING_TYPE_UNSPECIFIED"),
  forbiddenToScanCompute("FORBIDDEN_TO_SCAN_COMPUTE"),
  forbiddenUpdateToManagedScan("FORBIDDEN_UPDATE_TO_MANAGED_SCAN"),
  malformedFilter("MALFORMED_FILTER"),
  malformedResourceName("MALFORMED_RESOURCE_NAME"),
  projectInactive("PROJECT_INACTIVE"),
  requiredField("REQUIRED_FIELD"),
  resourceNameInconsistent("RESOURCE_NAME_INCONSISTENT"),
  scanAlreadyRunning("SCAN_ALREADY_RUNNING"),
  scanNotRunning("SCAN_NOT_RUNNING"),
  seedUrlDoesNotBelongToCurrentProject(
    "SEED_URL_DOES_NOT_BELONG_TO_CURRENT_PROJECT",
  ),
  seedUrlMalformed("SEED_URL_MALFORMED"),
  seedUrlMappedToNonRoutableAddress("SEED_URL_MAPPED_TO_NON_ROUTABLE_ADDRESS"),
  seedUrlMappedToUnreservedAddress("SEED_URL_MAPPED_TO_UNRESERVED_ADDRESS"),
  seedUrlHasNonRoutableIpAddress("SEED_URL_HAS_NON_ROUTABLE_IP_ADDRESS"),
  seedUrlHasUnreservedIpAddress("SEED_URL_HAS_UNRESERVED_IP_ADDRESS"),
  serviceAccountNotConfigured("SERVICE_ACCOUNT_NOT_CONFIGURED"),
  tooManyScans("TOO_MANY_SCANS"),
  unableToResolveProjectInfo("UNABLE_TO_RESOLVE_PROJECT_INFO"),
  unsupportedBlacklistPatternFormat("UNSUPPORTED_BLACKLIST_PATTERN_FORMAT"),
  unsupportedFilter("UNSUPPORTED_FILTER"),
  unsupportedFindingType("UNSUPPORTED_FINDING_TYPE"),
  unsupportedUrlScheme("UNSUPPORTED_URL_SCHEME"),
  cloudAssetInventoryAssetNotFound("CLOUD_ASSET_INVENTORY_ASSET_NOT_FOUND");

  static ScanConfigErrorCode fromValue(String value) => switch (value) {
    "CODE_UNSPECIFIED" => .codeUnspecified,
    "OK" => .ok,
    "INTERNAL_ERROR" => .internalError,
    "APPENGINE_API_BACKEND_ERROR" => .appengineApiBackendError,
    "APPENGINE_API_NOT_ACCESSIBLE" => .appengineApiNotAccessible,
    "APPENGINE_DEFAULT_HOST_MISSING" => .appengineDefaultHostMissing,
    "CANNOT_USE_GOOGLE_COM_ACCOUNT" => .cannotUseGoogleComAccount,
    "CANNOT_USE_OWNER_ACCOUNT" => .cannotUseOwnerAccount,
    "COMPUTE_API_BACKEND_ERROR" => .computeApiBackendError,
    "COMPUTE_API_NOT_ACCESSIBLE" => .computeApiNotAccessible,
    "CUSTOM_LOGIN_URL_DOES_NOT_BELONG_TO_CURRENT_PROJECT" =>
      .customLoginUrlDoesNotBelongToCurrentProject,
    "CUSTOM_LOGIN_URL_MALFORMED" => .customLoginUrlMalformed,
    "CUSTOM_LOGIN_URL_MAPPED_TO_NON_ROUTABLE_ADDRESS" =>
      .customLoginUrlMappedToNonRoutableAddress,
    "CUSTOM_LOGIN_URL_MAPPED_TO_UNRESERVED_ADDRESS" =>
      .customLoginUrlMappedToUnreservedAddress,
    "CUSTOM_LOGIN_URL_HAS_NON_ROUTABLE_IP_ADDRESS" =>
      .customLoginUrlHasNonRoutableIpAddress,
    "CUSTOM_LOGIN_URL_HAS_UNRESERVED_IP_ADDRESS" =>
      .customLoginUrlHasUnreservedIpAddress,
    "DUPLICATE_SCAN_NAME" => .duplicateScanName,
    "INVALID_FIELD_VALUE" => .invalidFieldValue,
    "FAILED_TO_AUTHENTICATE_TO_TARGET" => .failedToAuthenticateToTarget,
    "FINDING_TYPE_UNSPECIFIED" => .findingTypeUnspecified,
    "FORBIDDEN_TO_SCAN_COMPUTE" => .forbiddenToScanCompute,
    "FORBIDDEN_UPDATE_TO_MANAGED_SCAN" => .forbiddenUpdateToManagedScan,
    "MALFORMED_FILTER" => .malformedFilter,
    "MALFORMED_RESOURCE_NAME" => .malformedResourceName,
    "PROJECT_INACTIVE" => .projectInactive,
    "REQUIRED_FIELD" => .requiredField,
    "RESOURCE_NAME_INCONSISTENT" => .resourceNameInconsistent,
    "SCAN_ALREADY_RUNNING" => .scanAlreadyRunning,
    "SCAN_NOT_RUNNING" => .scanNotRunning,
    "SEED_URL_DOES_NOT_BELONG_TO_CURRENT_PROJECT" =>
      .seedUrlDoesNotBelongToCurrentProject,
    "SEED_URL_MALFORMED" => .seedUrlMalformed,
    "SEED_URL_MAPPED_TO_NON_ROUTABLE_ADDRESS" =>
      .seedUrlMappedToNonRoutableAddress,
    "SEED_URL_MAPPED_TO_UNRESERVED_ADDRESS" =>
      .seedUrlMappedToUnreservedAddress,
    "SEED_URL_HAS_NON_ROUTABLE_IP_ADDRESS" => .seedUrlHasNonRoutableIpAddress,
    "SEED_URL_HAS_UNRESERVED_IP_ADDRESS" => .seedUrlHasUnreservedIpAddress,
    "SERVICE_ACCOUNT_NOT_CONFIGURED" => .serviceAccountNotConfigured,
    "TOO_MANY_SCANS" => .tooManyScans,
    "UNABLE_TO_RESOLVE_PROJECT_INFO" => .unableToResolveProjectInfo,
    "UNSUPPORTED_BLACKLIST_PATTERN_FORMAT" =>
      .unsupportedBlacklistPatternFormat,
    "UNSUPPORTED_FILTER" => .unsupportedFilter,
    "UNSUPPORTED_FINDING_TYPE" => .unsupportedFindingType,
    "UNSUPPORTED_URL_SCHEME" => .unsupportedUrlScheme,
    "CLOUD_ASSET_INVENTORY_ASSET_NOT_FOUND" =>
      .cloudAssetInventoryAssetNotFound,
    _ => throw ArgumentError('Unknown ScanConfigErrorCode value: $value'),
  };
}
