# api_bindings.api.ChannelApi

## Load the API package
```dart
import 'package:api_bindings/api.dart';
```

All URIs are relative to *http://api-dev.okidoki.fun*

Method | HTTP request | Description
------------- | ------------- | -------------
[**deleteMessage**](ChannelApi.md#deletemessage) | **DELETE** /api/Channel/{channelId} | 
[**editMessage**](ChannelApi.md#editmessage) | **PATCH** /api/Channel/{channelId} | 
[**getMessages**](ChannelApi.md#getmessages) | **GET** /api/Channel/{channelId} | 
[**sendMessage**](ChannelApi.md#sendmessage) | **POST** /api/Channel/{channelId} | 


# **deleteMessage**
> deleteMessage(channelId, deleteMessageRequest)



### Example
```dart
import 'package:api_bindings/api.dart';

final api = ApiBindings().getChannelApi();
final SnowflakeId channelId = channelId_example; // SnowflakeId | 
final DeleteMessageRequest deleteMessageRequest = ; // DeleteMessageRequest | 

try {
    api.deleteMessage(channelId, deleteMessageRequest);
} on DioException catch (e) {
    print('Exception when calling ChannelApi->deleteMessage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **SnowflakeId**|  | 
 **deleteMessageRequest** | [**DeleteMessageRequest**](DeleteMessageRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/*+json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editMessage**
> ChatMessageDto editMessage(channelId, editMessageRequest)



### Example
```dart
import 'package:api_bindings/api.dart';

final api = ApiBindings().getChannelApi();
final SnowflakeId channelId = channelId_example; // SnowflakeId | 
final EditMessageRequest editMessageRequest = ; // EditMessageRequest | 

try {
    final response = api.editMessage(channelId, editMessageRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ChannelApi->editMessage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **SnowflakeId**|  | 
 **editMessageRequest** | [**EditMessageRequest**](EditMessageRequest.md)|  | 

### Return type

[**ChatMessageDto**](ChatMessageDto.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getMessages**
> List<ChatMessageDto> getMessages(channelId, cursor, direction)



### Example
```dart
import 'package:api_bindings/api.dart';

final api = ApiBindings().getChannelApi();
final SnowflakeId channelId = channelId_example; // SnowflakeId | 
final SnowflakeId cursor = cursor_example; // SnowflakeId | 
final QueryDirection direction = ; // QueryDirection | 

try {
    final response = api.getMessages(channelId, cursor, direction);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ChannelApi->getMessages: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **SnowflakeId**|  | 
 **cursor** | **SnowflakeId**|  | [optional] 
 **direction** | [**QueryDirection**](.md)|  | [optional] 

### Return type

[**List&lt;ChatMessageDto&gt;**](ChatMessageDto.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendMessage**
> ChatMessageDto sendMessage(channelId, sendMessageRequest)



### Example
```dart
import 'package:api_bindings/api.dart';

final api = ApiBindings().getChannelApi();
final SnowflakeId channelId = channelId_example; // SnowflakeId | 
final SendMessageRequest sendMessageRequest = ; // SendMessageRequest | 

try {
    final response = api.sendMessage(channelId, sendMessageRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ChannelApi->sendMessage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **SnowflakeId**|  | 
 **sendMessageRequest** | [**SendMessageRequest**](SendMessageRequest.md)|  | 

### Return type

[**ChatMessageDto**](ChatMessageDto.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

