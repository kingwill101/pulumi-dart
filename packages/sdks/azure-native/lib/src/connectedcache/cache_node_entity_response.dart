// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model representing Cache Node for ConnectedCache resource
class const CacheNodeEntityResponse({
  /// Cache node resource total addressable space defined by the Cidr Csv block.
  required final pulumi.Input<int> addressSpace,

  /// Customer requested day of week for mcc install of auto update cycle. 0 is default no selection. 1-7 are days of week, 1 is Sunday, 2 is Monday, etc.
  final pulumi.Input<int?>? autoUpdateRequestedDay,

  /// Customer requested time of the day for mcc install of auto update cycle, should be hh:mm
  final pulumi.Input<String?>? autoUpdateRequestedTime,

  /// Customer requested week of month for mcc install of auto update cycle. 0 is default no selection. 1-5 are valid weeks of month, 1 is first week, 2 is second week, etc.
  final pulumi.Input<int?>? autoUpdateRequestedWeek,

  /// Auto Update Ring Type which is stable or beta as new values. slow or fast are legacy from version 2026-06-01.
  final pulumi.Input<String?>? autoUpdateRingType,

  /// Cache node resource total addressable space defined by Bgp and Cidr Csv blocks.
  required final pulumi.Input<int> bgpAddressSpace,

  /// Cache node resource Bgp block count.
  required final pulumi.Input<int> bgpCidrBlocksCount,

  /// Cache node resource last Bgp Cidr Csv update timestamp
  required final pulumi.Input<String> bgpCidrCsvLastUpdateTime,

  /// Cache node resource bytes truncated from Bgp output file.
  required final pulumi.Input<int> bgpFileBytesTruncated,

  /// Cache node resource last Bgp report timestamp.
  required final pulumi.Input<String> bgpLastReportedTime,

  /// Cache node resource Bgp record count.
  required final pulumi.Input<int> bgpNumberOfRecords,

  /// Cache node resource Bgp update count.
  required final pulumi.Input<int> bgpNumberOfTimesUpdated,

  /// Cache node resource Bgp review feedback text.
  required final pulumi.Input<String> bgpReviewFeedback,

  /// Cache node resource Bgp review state string text.
  required final pulumi.Input<String> bgpReviewState,

  /// Cache node resource Bgp review state string text in detail.
  required final pulumi.Input<String> bgpReviewStateText,

  /// Cache node resource identifier of the cache node
  final pulumi.Input<String?>? cacheNodeId,

  /// Cache node resource name.
  final pulumi.Input<String?>? cacheNodeName,

  /// Cache node resource category.
  required final pulumi.Input<String> category,

  /// Cache node resource comma separated values of Cidrs.
  final pulumi.Input<List<String>?>? cidrCsv,

  /// Cache node resource last Cidr Csv update timestamp
  required final pulumi.Input<String> cidrCsvLastUpdateTime,

  /// Cache node resource current Cidr range precedence selection type.
  final pulumi.Input<int?>? cidrSelectionType,

  /// Cache node resource customer resource client tenant Id of subscription.
  required final pulumi.Input<String> clientTenantId,

  /// Cache node resource configuration state.
  required final pulumi.Input<String> configurationState,

  /// Cache node resource configuration state text.
  required final pulumi.Input<String> configurationStateText,

  /// Cache node resource container configuration details.
  required final pulumi.Input<String> containerConfigurations,

  /// Cache node resource Mcc container configuration details re-sync trigger.
  required final pulumi.Input<int> containerResyncTrigger,

  /// Cache node resource create async operation Id.
  required final pulumi.Input<String> createAsyncOperationId,

  /// Cache node resource customer resource Asn (autonomous system number)
  final pulumi.Input<int?>? customerAsn,

  /// Cache node resource customer resource GUID Id.
  required final pulumi.Input<String> customerId,

  /// Cache node resource customer index as string.
  final pulumi.Input<String?>? customerIndex,

  /// Cache node resource customer resource name.
  final pulumi.Input<String?>? customerName,

  /// Cache node resource deletion async operation Id.
  required final pulumi.Input<String> deleteAsyncOperationId,

  /// FQDN(fully qualified domain name) value of the mcc cache node
  final pulumi.Input<String?>? fullyQualifiedDomainName,

  /// Cache node resource Azure fully qualified resource Id.
  final pulumi.Input<String?>? fullyQualifiedResourceId,

  /// Cache node resource Mcc Container Id Uri.
  required final pulumi.Input<String> imageUri,

  /// Cache node resource Ip address.
  final pulumi.Input<String?>? ipAddress,

  /// Cache node resource flag for indicating if cache node is enabled.
  final pulumi.Input<bool?>? isEnabled,

  /// Cache node resource flag for determining if managed by enterprise as boolean.
  final pulumi.Input<bool?>? isEnterpriseManaged,

  /// Cache node resource flag for indicating the cache node resource is frozen (not selectable, not editable in UI).
  required final pulumi.Input<bool> isFrozen,

  /// Cache node resource last sync timestamp.
  required final pulumi.Input<String> lastSyncWithAzureTimestamp,

  /// Cache node resource last backend updated timestamp.
  required final pulumi.Input<String> lastUpdatedTimestamp,

  /// Cache node resource maximum allowed egress in Mbps.
  final pulumi.Input<int?>? maxAllowableEgressInMbps,

  /// Cache node resource maximum allowed probability of egress.
  required final pulumi.Input<double> maxAllowableProbability,

  /// Cache node resource release version.
  required final pulumi.Input<int> releaseVersion,

  /// Cache node resource review feedback text.
  required final pulumi.Input<String> reviewFeedback,

  /// Cache node resource review process state as integer
  required final pulumi.Input<int> reviewState,

  /// Cache node resource review state text.
  required final pulumi.Input<String> reviewStateText,

  /// Cache node resource flag for determining if customer will be migrated.
  final pulumi.Input<bool?>? shouldMigrate,

  /// Cache node resource attempts to sync with Azure.
  required final pulumi.Input<int> synchWithAzureAttemptsCount,

  /// Cache node resource Mcc container deployment worker connection count.
  required final pulumi.Input<int> workerConnections,

  /// Cache node resource last updated Mcc container deployment worker connection count timestamp.
  required final pulumi.Input<String> workerConnectionsLastUpdatedDateTime,

  /// Cache node resource Azure XCid.
  required final pulumi.Input<String> xCid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpace': addressSpace,
      'autoUpdateRequestedDay': ?autoUpdateRequestedDay,
      'autoUpdateRequestedTime': ?autoUpdateRequestedTime,
      'autoUpdateRequestedWeek': ?autoUpdateRequestedWeek,
      'autoUpdateRingType': ?autoUpdateRingType,
      'bgpAddressSpace': bgpAddressSpace,
      'bgpCidrBlocksCount': bgpCidrBlocksCount,
      'bgpCidrCsvLastUpdateTime': bgpCidrCsvLastUpdateTime,
      'bgpFileBytesTruncated': bgpFileBytesTruncated,
      'bgpLastReportedTime': bgpLastReportedTime,
      'bgpNumberOfRecords': bgpNumberOfRecords,
      'bgpNumberOfTimesUpdated': bgpNumberOfTimesUpdated,
      'bgpReviewFeedback': bgpReviewFeedback,
      'bgpReviewState': bgpReviewState,
      'bgpReviewStateText': bgpReviewStateText,
      'cacheNodeId': ?cacheNodeId,
      'cacheNodeName': ?cacheNodeName,
      'category': category,
      'cidrCsv': ?cidrCsv,
      'cidrCsvLastUpdateTime': cidrCsvLastUpdateTime,
      'cidrSelectionType': ?cidrSelectionType,
      'clientTenantId': clientTenantId,
      'configurationState': configurationState,
      'configurationStateText': configurationStateText,
      'containerConfigurations': containerConfigurations,
      'containerResyncTrigger': containerResyncTrigger,
      'createAsyncOperationId': createAsyncOperationId,
      'customerAsn': ?customerAsn,
      'customerId': customerId,
      'customerIndex': ?customerIndex,
      'customerName': ?customerName,
      'deleteAsyncOperationId': deleteAsyncOperationId,
      'fullyQualifiedDomainName': ?fullyQualifiedDomainName,
      'fullyQualifiedResourceId': ?fullyQualifiedResourceId,
      'imageUri': imageUri,
      'ipAddress': ?ipAddress,
      'isEnabled': ?isEnabled,
      'isEnterpriseManaged': ?isEnterpriseManaged,
      'isFrozen': isFrozen,
      'lastSyncWithAzureTimestamp': lastSyncWithAzureTimestamp,
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
      'maxAllowableEgressInMbps': ?maxAllowableEgressInMbps,
      'maxAllowableProbability': maxAllowableProbability,
      'releaseVersion': releaseVersion,
      'reviewFeedback': reviewFeedback,
      'reviewState': reviewState,
      'reviewStateText': reviewStateText,
      'shouldMigrate': ?shouldMigrate,
      'synchWithAzureAttemptsCount': synchWithAzureAttemptsCount,
      'workerConnections': workerConnections,
      'workerConnectionsLastUpdatedDateTime':
          workerConnectionsLastUpdatedDateTime,
      'xCid': xCid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpace: pulumi.decodeInput(map['addressSpace'], pulumi.decodeInt),
      autoUpdateRequestedDay: pulumi.decodeOptionalInput(
        map['autoUpdateRequestedDay'],
        pulumi.decodeInt,
      ),
      autoUpdateRequestedTime: pulumi.decodeOptionalInput(
        map['autoUpdateRequestedTime'],
        pulumi.decodeString,
      ),
      autoUpdateRequestedWeek: pulumi.decodeOptionalInput(
        map['autoUpdateRequestedWeek'],
        pulumi.decodeInt,
      ),
      autoUpdateRingType: pulumi.decodeOptionalInput(
        map['autoUpdateRingType'],
        pulumi.decodeString,
      ),
      bgpAddressSpace: pulumi.decodeInput(
        map['bgpAddressSpace'],
        pulumi.decodeInt,
      ),
      bgpCidrBlocksCount: pulumi.decodeInput(
        map['bgpCidrBlocksCount'],
        pulumi.decodeInt,
      ),
      bgpCidrCsvLastUpdateTime: pulumi.decodeInput(
        map['bgpCidrCsvLastUpdateTime'],
        pulumi.decodeString,
      ),
      bgpFileBytesTruncated: pulumi.decodeInput(
        map['bgpFileBytesTruncated'],
        pulumi.decodeInt,
      ),
      bgpLastReportedTime: pulumi.decodeInput(
        map['bgpLastReportedTime'],
        pulumi.decodeString,
      ),
      bgpNumberOfRecords: pulumi.decodeInput(
        map['bgpNumberOfRecords'],
        pulumi.decodeInt,
      ),
      bgpNumberOfTimesUpdated: pulumi.decodeInput(
        map['bgpNumberOfTimesUpdated'],
        pulumi.decodeInt,
      ),
      bgpReviewFeedback: pulumi.decodeInput(
        map['bgpReviewFeedback'],
        pulumi.decodeString,
      ),
      bgpReviewState: pulumi.decodeInput(
        map['bgpReviewState'],
        pulumi.decodeString,
      ),
      bgpReviewStateText: pulumi.decodeInput(
        map['bgpReviewStateText'],
        pulumi.decodeString,
      ),
      cacheNodeId: pulumi.decodeOptionalInput(
        map['cacheNodeId'],
        pulumi.decodeString,
      ),
      cacheNodeName: pulumi.decodeOptionalInput(
        map['cacheNodeName'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      cidrCsv: pulumi.decodeOptionalInput(
        map['cidrCsv'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrCsvLastUpdateTime: pulumi.decodeInput(
        map['cidrCsvLastUpdateTime'],
        pulumi.decodeString,
      ),
      cidrSelectionType: pulumi.decodeOptionalInput(
        map['cidrSelectionType'],
        pulumi.decodeInt,
      ),
      clientTenantId: pulumi.decodeInput(
        map['clientTenantId'],
        pulumi.decodeString,
      ),
      configurationState: pulumi.decodeInput(
        map['configurationState'],
        pulumi.decodeString,
      ),
      configurationStateText: pulumi.decodeInput(
        map['configurationStateText'],
        pulumi.decodeString,
      ),
      containerConfigurations: pulumi.decodeInput(
        map['containerConfigurations'],
        pulumi.decodeString,
      ),
      containerResyncTrigger: pulumi.decodeInput(
        map['containerResyncTrigger'],
        pulumi.decodeInt,
      ),
      createAsyncOperationId: pulumi.decodeInput(
        map['createAsyncOperationId'],
        pulumi.decodeString,
      ),
      customerAsn: pulumi.decodeOptionalInput(
        map['customerAsn'],
        pulumi.decodeInt,
      ),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
      customerIndex: pulumi.decodeOptionalInput(
        map['customerIndex'],
        pulumi.decodeString,
      ),
      customerName: pulumi.decodeOptionalInput(
        map['customerName'],
        pulumi.decodeString,
      ),
      deleteAsyncOperationId: pulumi.decodeInput(
        map['deleteAsyncOperationId'],
        pulumi.decodeString,
      ),
      fullyQualifiedDomainName: pulumi.decodeOptionalInput(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      fullyQualifiedResourceId: pulumi.decodeOptionalInput(
        map['fullyQualifiedResourceId'],
        pulumi.decodeString,
      ),
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      isEnterpriseManaged: pulumi.decodeOptionalInput(
        map['isEnterpriseManaged'],
        pulumi.decodeBool,
      ),
      isFrozen: pulumi.decodeInput(map['isFrozen'], pulumi.decodeBool),
      lastSyncWithAzureTimestamp: pulumi.decodeInput(
        map['lastSyncWithAzureTimestamp'],
        pulumi.decodeString,
      ),
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      maxAllowableEgressInMbps: pulumi.decodeOptionalInput(
        map['maxAllowableEgressInMbps'],
        pulumi.decodeInt,
      ),
      maxAllowableProbability: pulumi.decodeInput(
        map['maxAllowableProbability'],
        pulumi.decodeNumber,
      ),
      releaseVersion: pulumi.decodeInput(
        map['releaseVersion'],
        pulumi.decodeInt,
      ),
      reviewFeedback: pulumi.decodeInput(
        map['reviewFeedback'],
        pulumi.decodeString,
      ),
      reviewState: pulumi.decodeInput(map['reviewState'], pulumi.decodeInt),
      reviewStateText: pulumi.decodeInput(
        map['reviewStateText'],
        pulumi.decodeString,
      ),
      shouldMigrate: pulumi.decodeOptionalInput(
        map['shouldMigrate'],
        pulumi.decodeBool,
      ),
      synchWithAzureAttemptsCount: pulumi.decodeInput(
        map['synchWithAzureAttemptsCount'],
        pulumi.decodeInt,
      ),
      workerConnections: pulumi.decodeInput(
        map['workerConnections'],
        pulumi.decodeInt,
      ),
      workerConnectionsLastUpdatedDateTime: pulumi.decodeInput(
        map['workerConnectionsLastUpdatedDateTime'],
        pulumi.decodeString,
      ),
      xCid: pulumi.decodeInput(map['xCid'], pulumi.decodeString),
    );
  }
}
