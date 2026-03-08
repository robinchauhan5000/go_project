package types

type ResponseType struct {
	Message string `json:"message"`
	Data    any `json:"data,omitempty"`
	Error   *CustomError `json:"error,omitempty"`
	Status  int `json:"status"`
}

func SuccessWithoutDataResponse(message string) ResponseType {
	return ResponseType{
		Message: message,
		Data:    nil,
		Error:   nil,
		Status:  200,
	}
}

func ErrorResponse(message string, code int, data any, status int) ResponseType {
	return ResponseType{
		Message: message,
		Error:   &CustomError{Message: message, Code: code, Data: data},
		Status:  status,
	}
}
func SuccessResponseWithData(message string, data any) ResponseType {
	return ResponseType{
		Message: message,
		Data:    data,
		Error:   nil,
		Status:  200,
	}
}