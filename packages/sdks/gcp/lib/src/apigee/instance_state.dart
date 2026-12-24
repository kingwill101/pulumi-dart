// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_access_logging_config.dart';

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// Access logging configuration enables the access logging feature at the instance.
  /// Apigee customers can enable access logging to ship the access logs to their own project's cloud logging.
  /// Structure is documented below.
  final pulumi.Input<InstanceAccessLoggingConfig?>? accessLoggingConfig,

  /// Optional. Customer accept list represents the list of projects (id/number) on customer
  /// side that can privately connect to the service attachment. It is an optional field
  /// which the customers can provide during the instance creation. By default, the customer
  /// project associated with the Apigee organization will be included to the list.
  final pulumi.Input<List<String>?>? consumerAcceptLists,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the instance.
  final pulumi.Input<String?>? description,

  /// Customer Managed Encryption Key (CMEK) used for disk and volume encryption. Required for Apigee paid subscriptions only.
  /// Use the following format: `projects/([^/]+)/locations/([^/]+)/keyRings/([^/]+)/cryptoKeys/([^/]+)`
  final pulumi.Input<String?>? diskEncryptionKeyName,

  /// Display name of the instance.
  final pulumi.Input<String?>? displayName,

  /// Output only. Hostname or IP address of the exposed Apigee endpoint used by clients to connect to the service.
  final pulumi.Input<String?>? host,

  /// IP range represents the customer-provided CIDR block of length 22 that will be used for
  /// the Apigee instance creation. This optional range, if provided, should be freely
  /// available as part of larger named range the customer has allocated to the Service
  /// Networking peering. If this is not provided, Apigee will automatically request for any
  /// available /22 CIDR block from Service Networking. The customer should use this CIDR block
  /// for configuring their firewall needs to allow traffic from Apigee.
  /// Input format: "a.b.c.d/22"
  final pulumi.Input<String?>? ipRange,

  /// Required. Compute Engine location where the instance resides.
  final pulumi.Input<String?>? location,

  /// Resource ID of the instance.
  final pulumi.Input<String?>? name,

  /// The Apigee Organization associated with the Apigee instance,
  /// in the format `organizations/{{org_name}}`.
  final pulumi.Input<String?>? orgId,

  /// The size of the CIDR block range that will be reserved by the instance. For valid values,
  /// see [CidrRange](https://cloud.google.com/apigee/docs/reference/apis/apigee/rest/v1/organizations.instances#CidrRange) on the documentation.
  final pulumi.Input<String?>? peeringCidrRange,

  /// Output only. Port number of the exposed Apigee endpoint.
  final pulumi.Input<String?>? port,

  /// Output only. Resource name of the service attachment created for the instance in
  /// the format: projects/*/regions/*/serviceAttachments/* Apigee customers can privately
  /// forward traffic to this service attachment using the PSC endpoints.
  final pulumi.Input<String?>? serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLoggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceAccessLoggingConfig,
            Map<String, dynamic>
          >(accessLoggingConfig, (value) => value.toMap()),
      'consumerAcceptLists': ?consumerAcceptLists,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'diskEncryptionKeyName': ?diskEncryptionKeyName,
      'displayName': ?displayName,
      'host': ?host,
      'ipRange': ?ipRange,
      'location': ?location,
      'name': ?name,
      'orgId': ?orgId,
      'peeringCidrRange': ?peeringCidrRange,
      'port': ?port,
      'serviceAttachment': ?serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLoggingConfig: pulumi.decodeOptionalObjectInput(
        map['accessLoggingConfig'],
        InstanceAccessLoggingConfig.fromMap,
      ),
      consumerAcceptLists: pulumi.decodeOptionalInput(
        map['consumerAcceptLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diskEncryptionKeyName: pulumi.decodeOptionalInput(
        map['diskEncryptionKeyName'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      ipRange: pulumi.decodeOptionalInput(map['ipRange'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      peeringCidrRange: pulumi.decodeOptionalInput(
        map['peeringCidrRange'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      serviceAttachment: pulumi.decodeOptionalInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
