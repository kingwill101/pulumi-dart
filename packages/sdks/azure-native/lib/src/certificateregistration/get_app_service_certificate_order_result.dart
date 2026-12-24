// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_service_certificate_response.dart';
import 'certificate_details_response.dart';
import 'certificate_order_contact_response.dart';

/// Result data returned by getAppServiceCertificateOrder.
class GetAppServiceCertificateOrderResult {
  /// Reasons why App Service Certificate is not renewable at the current moment.
  final List<String>? appServiceCertificateNotRenewableReasons;

  /// &lt;code&gt;true&lt;/code&gt; if the certificate should be automatically renewed when it expires; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final bool? autoRenew;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// State of the Key Vault secret.
  final Map<String, AppServiceCertificateResponse>? certificates;

  /// Contact info
  final CertificateOrderContactResponse? contact;

  /// Last CSR that was created for this order.
  final String? csr;

  /// Certificate distinguished name.
  final String? distinguishedName;

  /// Domain verification token.
  final String? domainVerificationToken;

  /// Certificate expiration time.
  final String? expirationTime;

  /// Resource Id.
  final String? id;

  /// Intermediate certificate.
  final CertificateDetailsResponse? intermediate;

  /// &lt;code&gt;true&lt;/code&gt; if private key is external; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final bool? isPrivateKeyExternal;

  /// Certificate key size.
  final int? keySize;

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final String? kind;

  /// Certificate last issuance time.
  final String? lastCertificateIssuanceTime;

  /// Resource Location.
  final String? location;

  /// Resource Name.
  final String? name;

  /// Time stamp when the certificate would be auto renewed next
  final String? nextAutoRenewalTimeStamp;

  /// Certificate product type.
  final String? productType;

  /// Status of certificate order.
  final String? provisioningState;

  /// Root certificate.
  final CertificateDetailsResponse? root;

  /// Current serial number of the certificate.
  final String? serialNumber;

  /// Signed certificate.
  final CertificateDetailsResponse? signedCertificate;

  /// Current order status.
  final String? status;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Resource type.
  final String? type;

  /// Duration in years (must be 1).
  final int? validityInYears;

  /// Creates a new [GetAppServiceCertificateOrderResult].
  /// [appServiceCertificateNotRenewableReasons] Reasons why App Service Certificate is not renewable at the current moment.
  /// [autoRenew] &lt;code&gt;true&lt;/code&gt; if the certificate should be automatically renewed when it expires; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [certificates] State of the Key Vault secret.
  /// [contact] Contact info
  /// [csr] Last CSR that was created for this order.
  /// [distinguishedName] Certificate distinguished name.
  /// [domainVerificationToken] Domain verification token.
  /// [expirationTime] Certificate expiration time.
  /// [id] Resource Id.
  /// [intermediate] Intermediate certificate.
  /// [isPrivateKeyExternal] &lt;code&gt;true&lt;/code&gt; if private key is external; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [keySize] Certificate key size.
  /// [kind] Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  /// [lastCertificateIssuanceTime] Certificate last issuance time.
  /// [location] Resource Location.
  /// [name] Resource Name.
  /// [nextAutoRenewalTimeStamp] Time stamp when the certificate would be auto renewed next
  /// [productType] Certificate product type.
  /// [provisioningState] Status of certificate order.
  /// [root] Root certificate.
  /// [serialNumber] Current serial number of the certificate.
  /// [signedCertificate] Signed certificate.
  /// [status] Current order status.
  /// [tags] Resource tags.
  /// [type] Resource type.
  /// [validityInYears] Duration in years (must be 1).
  new({
    this.appServiceCertificateNotRenewableReasons,
    bool? autoRenew,
    this.azureApiVersion,
    this.certificates,
    this.contact,
    this.csr,
    this.distinguishedName,
    this.domainVerificationToken,
    this.expirationTime,
    this.id,
    this.intermediate,
    this.isPrivateKeyExternal,
    int? keySize,
    this.kind,
    this.lastCertificateIssuanceTime,
    this.location,
    this.name,
    this.nextAutoRenewalTimeStamp,
    this.productType,
    this.provisioningState,
    this.root,
    this.serialNumber,
    this.signedCertificate,
    this.status,
    this.tags,
    this.type,
    int? validityInYears,
  }) : autoRenew = autoRenew ?? true,
       keySize = keySize ?? 2048,
       validityInYears = validityInYears ?? 1;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceCertificateNotRenewableReasons':
          ?appServiceCertificateNotRenewableReasons,
      'autoRenew': ?autoRenew,
      'azureApiVersion': ?azureApiVersion,
      'certificates': ?switch (certificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            AppServiceCertificateResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'contact': ?contact?.toMap(),
      'csr': ?csr,
      'distinguishedName': ?distinguishedName,
      'domainVerificationToken': ?domainVerificationToken,
      'expirationTime': ?expirationTime,
      'id': ?id,
      'intermediate': ?intermediate?.toMap(),
      'isPrivateKeyExternal': ?isPrivateKeyExternal,
      'keySize': ?keySize,
      'kind': ?kind,
      'lastCertificateIssuanceTime': ?lastCertificateIssuanceTime,
      'location': ?location,
      'name': ?name,
      'nextAutoRenewalTimeStamp': ?nextAutoRenewalTimeStamp,
      'productType': ?productType,
      'provisioningState': ?provisioningState,
      'root': ?root?.toMap(),
      'serialNumber': ?serialNumber,
      'signedCertificate': ?signedCertificate?.toMap(),
      'status': ?status,
      'tags': ?tags,
      'type': ?type,
      'validityInYears': ?validityInYears,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceCertificateNotRenewableReasons: pulumi.decodeOptional(
        map['appServiceCertificateNotRenewableReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoRenew: pulumi.decodeOptional(map['autoRenew'], pulumi.decodeBool),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      certificates: pulumi.decodeOptional(
        map['certificates'],
        (value) => pulumi.decodeObjectMap(
          value,
          AppServiceCertificateResponse.fromMap,
        ),
      ),
      contact: pulumi.decodeNullableObject(
        map['contact'],
        CertificateOrderContactResponse.fromMap,
      ),
      csr: pulumi.decodeOptional(map['csr'], pulumi.decodeString),
      distinguishedName: pulumi.decodeOptional(
        map['distinguishedName'],
        pulumi.decodeString,
      ),
      domainVerificationToken: pulumi.decodeOptional(
        map['domainVerificationToken'],
        pulumi.decodeString,
      ),
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      intermediate: pulumi.decodeNullableObject(
        map['intermediate'],
        CertificateDetailsResponse.fromMap,
      ),
      isPrivateKeyExternal: pulumi.decodeOptional(
        map['isPrivateKeyExternal'],
        pulumi.decodeBool,
      ),
      keySize: pulumi.decodeOptional(map['keySize'], pulumi.decodeInt),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastCertificateIssuanceTime: pulumi.decodeOptional(
        map['lastCertificateIssuanceTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nextAutoRenewalTimeStamp: pulumi.decodeOptional(
        map['nextAutoRenewalTimeStamp'],
        pulumi.decodeString,
      ),
      productType: pulumi.decodeOptional(
        map['productType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      root: pulumi.decodeNullableObject(
        map['root'],
        CertificateDetailsResponse.fromMap,
      ),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signedCertificate: pulumi.decodeNullableObject(
        map['signedCertificate'],
        CertificateDetailsResponse.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validityInYears: pulumi.decodeOptional(
        map['validityInYears'],
        pulumi.decodeInt,
      ),
    );
  }
}
