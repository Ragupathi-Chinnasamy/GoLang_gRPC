package main

import (
	"context"
	"fmt"
	"log"
	"time"

	pb "grpc-demo/proto/gen/go/calculator/v1"

	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials/insecure"
)

func main() {
	conn, err := grpc.NewClient(
		"0.0.0.0:50051",
		grpc.WithTransportCredentials(insecure.NewCredentials()),
	)

	if err != nil {
		log.Fatal(err)
	}

	defer conn.Close()

	client := pb.NewCalculatorClient(conn)

	ctx, cancel := context.WithTimeout(context.Background(), time.Second)
	defer cancel()

	res, err := client.Add(ctx, &pb.AddRequest{
		A: 15,
		B: 25,
	})
	if err != nil {
		log.Fatal(err)
	}

	fmt.Println("Result:", res.Result)
}
