# api_bindings.model.AuditLogEntry

## Load the model package
```dart
import 'package:api_bindings/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**action** | **String** |  | 
**category** | **String** |  | [optional] 
**outcome** | [**AuditLogOutcome**](AuditLogOutcome.md) |  | [optional] 
**actorKind** | **String** |  | [optional] 
**actorId** | **String** |  | [optional] 
**onBehalfOfId** | **String** |  | [optional] 
**targetKind** | **String** |  | [optional] 
**targetId** | **String** |  | [optional] 
**reason** | **String** |  | [optional] 
**failureCode** | **String** |  | [optional] 
**messageType** | **String** |  | 
**correlationId** | **String** |  | [optional] 
**occurredAtUtc** | [**DateTime**](DateTime.md) |  | [optional] 
**duration** | **String** |  | [optional] 
**properties** | **Map&lt;String, String&gt;** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


