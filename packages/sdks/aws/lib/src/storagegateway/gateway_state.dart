// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_gateway_network_interface.dart';
import 'gateway_maintenance_start_time.dart';
import 'gateway_smb_active_directory_settings.dart';

/// Input properties used for looking up and filtering Gateway resources.
class const GatewayState({
  /// Gateway activation key during resource creation. Conflicts with `gatewayIpAddress`. Additional information is available in the [Storage Gateway User Guide](https://docs.aws.amazon.com/storagegateway/latest/userguide/get-activation-key.html).
  final pulumi.Input<String?>? activationKey,

  /// ARN of the gateway.
  final pulumi.Input<String?>? arn,

  /// The average download bandwidth rate limit in bits per second. This is supported for the `CACHED`, `STORED`, and `VTL` gateway types.
  final pulumi.Input<int?>? averageDownloadRateLimitInBitsPerSec,

  /// The average upload bandwidth rate limit in bits per second. This is supported for the `CACHED`, `STORED`, and `VTL` gateway types.
  final pulumi.Input<int?>? averageUploadRateLimitInBitsPerSec,

  /// ARN of the Amazon CloudWatch log group to use to monitor and log events in the gateway.
  final pulumi.Input<String?>? cloudwatchLogGroupArn,

  /// The ID of the Amazon EC2 instance that was used to launch the gateway.
  final pulumi.Input<String?>? ec2InstanceId,

  /// The type of endpoint for your gateway.
  final pulumi.Input<String?>? endpointType,

  /// Identifier of the gateway.
  final pulumi.Input<String?>? gatewayId,

  /// Gateway IP address to retrieve activation key during resource creation. Conflicts with `activationKey`. Gateway must be accessible on port 80 from where this provider is running. Additional information is available in the [Storage Gateway User Guide](https://docs.aws.amazon.com/storagegateway/latest/userguide/get-activation-key.html).
  final pulumi.Input<String?>? gatewayIpAddress,

  /// Name of the gateway.
  final pulumi.Input<String?>? gatewayName,

  /// An array that contains descriptions of the gateway network interfaces. See Gateway Network Interface.
  final pulumi.Input<List<GatewayGatewayNetworkInterface>?>?
  gatewayNetworkInterfaces,

  /// Time zone for the gateway. The time zone is of the format "GMT", "GMT-hr:mm", or "GMT+hr:mm". For example, `GMT-4:00` indicates the time is 4 hours behind GMT. The time zone is used, for example, for scheduling snapshots and your gateway's maintenance schedule.
  final pulumi.Input<String?>? gatewayTimezone,

  /// Type of the gateway. The default value is `STORED`. Valid values: `CACHED`, `FILE_FSX_SMB`, `FILE_S3`, `STORED`, `VTL`.
  final pulumi.Input<String?>? gatewayType,

  /// VPC endpoint address to be used when activating your gateway. This should be used when your instance is in a private subnet. Requires HTTP access from client computer running Pulumi. More info on what ports are required by your VPC Endpoint Security group in [Activating a Gateway in a VPC](https://docs.aws.amazon.com/storagegateway/latest/userguide/gateway-private-link.html).
  final pulumi.Input<String?>? gatewayVpcEndpoint,

  /// The type of hypervisor environment used by the host.
  final pulumi.Input<String?>? hostEnvironment,

  /// The gateway's weekly maintenance start time information, including day and time of the week. The maintenance time is the time in your gateway's time zone. More details below.
  final pulumi.Input<GatewayMaintenanceStartTime?>? maintenanceStartTime,

  /// Type of medium changer to use for tape gateway. This provider cannot detect drift of this argument. Valid values: `STK-L700`, `AWS-Gateway-VTL`, `IBM-03584L32-0402`.
  final pulumi.Input<String?>? mediumChangerType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Nested argument with Active Directory domain join information for Server Message Block (SMB) file shares. Only valid for `FILE_S3` and `FILE_FSX_SMB` gateway types. Must be set before creating `ActiveDirectory` authentication SMB file shares. More details below.
  final pulumi.Input<GatewaySmbActiveDirectorySettings?>?
  smbActiveDirectorySettings,

  /// Specifies whether the shares on this gateway appear when listing shares.
  final pulumi.Input<bool?>? smbFileShareVisibility,

  /// Guest password for Server Message Block (SMB) file shares. Only valid for `FILE_S3` and `FILE_FSX_SMB` gateway types. Must be set before creating `GuestAccess` authentication SMB file shares. This provider can only detect drift of the existence of a guest password, not its actual value from the gateway. This provider can however update the password with changing the argument.
  final pulumi.Input<String?>? smbGuestPassword,

  /// Type of security strategy. Valid values are `ClientSpecified`, `MandatorySigning`, `MandatoryEncryption`, and `MandatoryEncryptionNoAes128`. See [Setting a Security Level for Your Gateway](https://docs.aws.amazon.com/storagegateway/latest/userguide/managing-gateway-file.html#security-strategy) for more information.
  final pulumi.Input<String?>? smbSecurityStrategy,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// &gt; **NOTE:** One of `activationKey` or `gatewayIpAddress` must be provided for resource creation (gateway activation). Neither is required for resource import. If using `gatewayIpAddress`, this provider must be able to make an HTTP (port 80) GET request to the specified IP address from where it is running.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of tape drive to use for tape gateway. This provider cannot detect drift of this argument. Valid values: `IBM-ULT3580-TD5`.
  final pulumi.Input<String?>? tapeDriveType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationKey': ?activationKey,
      'arn': ?arn,
      'averageDownloadRateLimitInBitsPerSec':
          ?averageDownloadRateLimitInBitsPerSec,
      'averageUploadRateLimitInBitsPerSec': ?averageUploadRateLimitInBitsPerSec,
      'cloudwatchLogGroupArn': ?cloudwatchLogGroupArn,
      'ec2InstanceId': ?ec2InstanceId,
      'endpointType': ?endpointType,
      'gatewayId': ?gatewayId,
      'gatewayIpAddress': ?gatewayIpAddress,
      'gatewayName': ?gatewayName,
      'gatewayNetworkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<GatewayGatewayNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            gatewayNetworkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayGatewayNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gatewayTimezone': ?gatewayTimezone,
      'gatewayType': ?gatewayType,
      'gatewayVpcEndpoint': ?gatewayVpcEndpoint,
      'hostEnvironment': ?hostEnvironment,
      'maintenanceStartTime':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayMaintenanceStartTime,
            Map<String, dynamic>
          >(maintenanceStartTime, (value) => value.toMap()),
      'mediumChangerType': ?mediumChangerType,
      'region': ?region,
      'smbActiveDirectorySettings':
          ?pulumi.Input.mapOptionalInputValue<
            GatewaySmbActiveDirectorySettings,
            Map<String, dynamic>
          >(smbActiveDirectorySettings, (value) => value.toMap()),
      'smbFileShareVisibility': ?smbFileShareVisibility,
      'smbGuestPassword': ?smbGuestPassword,
      'smbSecurityStrategy': ?smbSecurityStrategy,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tapeDriveType': ?tapeDriveType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationKey: pulumi.decodeOptionalInput(
        map['activationKey'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      averageDownloadRateLimitInBitsPerSec: pulumi.decodeOptionalInput(
        map['averageDownloadRateLimitInBitsPerSec'],
        pulumi.decodeInt,
      ),
      averageUploadRateLimitInBitsPerSec: pulumi.decodeOptionalInput(
        map['averageUploadRateLimitInBitsPerSec'],
        pulumi.decodeInt,
      ),
      cloudwatchLogGroupArn: pulumi.decodeOptionalInput(
        map['cloudwatchLogGroupArn'],
        pulumi.decodeString,
      ),
      ec2InstanceId: pulumi.decodeOptionalInput(
        map['ec2InstanceId'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeOptionalInput(
        map['gatewayId'],
        pulumi.decodeString,
      ),
      gatewayIpAddress: pulumi.decodeOptionalInput(
        map['gatewayIpAddress'],
        pulumi.decodeString,
      ),
      gatewayName: pulumi.decodeOptionalInput(
        map['gatewayName'],
        pulumi.decodeString,
      ),
      gatewayNetworkInterfaces: pulumi.decodeOptionalInput(
        map['gatewayNetworkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GatewayGatewayNetworkInterface.fromMap,
        ),
      ),
      gatewayTimezone: pulumi.decodeOptionalInput(
        map['gatewayTimezone'],
        pulumi.decodeString,
      ),
      gatewayType: pulumi.decodeOptionalInput(
        map['gatewayType'],
        pulumi.decodeString,
      ),
      gatewayVpcEndpoint: pulumi.decodeOptionalInput(
        map['gatewayVpcEndpoint'],
        pulumi.decodeString,
      ),
      hostEnvironment: pulumi.decodeOptionalInput(
        map['hostEnvironment'],
        pulumi.decodeString,
      ),
      maintenanceStartTime: pulumi.decodeOptionalObjectInput(
        map['maintenanceStartTime'],
        GatewayMaintenanceStartTime.fromMap,
      ),
      mediumChangerType: pulumi.decodeOptionalInput(
        map['mediumChangerType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      smbActiveDirectorySettings: pulumi.decodeOptionalObjectInput(
        map['smbActiveDirectorySettings'],
        GatewaySmbActiveDirectorySettings.fromMap,
      ),
      smbFileShareVisibility: pulumi.decodeOptionalInput(
        map['smbFileShareVisibility'],
        pulumi.decodeBool,
      ),
      smbGuestPassword: pulumi.decodeOptionalInput(
        map['smbGuestPassword'],
        pulumi.decodeString,
      ),
      smbSecurityStrategy: pulumi.decodeOptionalInput(
        map['smbSecurityStrategy'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tapeDriveType: pulumi.decodeOptionalInput(
        map['tapeDriveType'],
        pulumi.decodeString,
      ),
    );
  }
}
