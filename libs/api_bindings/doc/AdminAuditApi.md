# api_bindings.api.AdminAuditApi

## Load the API package
```dart
import 'package:api_bindings/api.dart';
```

All URIs are relative to *http://api-dev.okidoki.fun*

Method | HTTP request | Description
------------- | ------------- | -------------
[**query**](AdminAuditApi.md#query) | **GET** /api/admin/audit | 


# **query**
> List<AuditLogEntry> query(actorId, action, targetKind, targetId, outcome, from, to, beforeId, limit)



### Example
```dart
import 'package:api_bindings/api.dart';

final api = ApiBindings().getAdminAuditApi();
final String actorId = actorId_example; // String | 
final String action = action_example; // String | 
final String targetKind = targetKind_example; // String | 
final String targetId = targetId_example; // String | 
final AuditLogOutcome outcome = ; // AuditLogOutcome | 
final DateTime from = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime to = 2013-10-20T19:20:30+01:00; // DateTime | 
final String beforeId = beforeId_example; // String | 
final int limit = 56; // int | 

try {
    final response = api.query(actorId, action, targetKind, targetId, outcome, from, to, beforeId, limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminAuditApi->query: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **actorId** | **String**|  | [optional] 
 **action** | **String**|  | [optional] 
 **targetKind** | **String**|  | [optional] 
 **targetId** | **String**|  | [optional] 
 **outcome** | [**AuditLogOutcome**](.md)|  | [optional] 
 **from** | **DateTime**|  | [optional] 
 **to** | **DateTime**|  | [optional] 
 **beforeId** | **String**|  | [optional] 
 **limit** | **int**|  | [optional] 

### Return type

[**List&lt;AuditLogEntry&gt;**](AuditLogEntry.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

