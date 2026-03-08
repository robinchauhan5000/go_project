package types

import "fmt"

type CustomError struct {
	Message string `json:"message"`
	Code    int    `json:"code"`
	Data    any    `json:"data"`
}

func (e *CustomError) Error() string {
	return fmt.Sprintf("message: %s, code: %d, data: %v", e.Message, e.Code, e.Data)
}
