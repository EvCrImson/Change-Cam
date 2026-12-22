package main

import (
	"Change_Cam/utils"

	"github.com/gin-gonic/gin"
)

func main() {
	r := gin.Default()
	r.POST("enviando_fotos", utils.Recebendo_fotos)
	r.GET("recebendos_fots", utils.Enviando_fotos)
}
