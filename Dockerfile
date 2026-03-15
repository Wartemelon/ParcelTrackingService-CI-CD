FROM golang:1.25.3
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download 
COPY *.go ./
COPY tracker.db ./
RUN GOOS=linux GOARCH=amd64 go build -o /parcel_tracking_service
CMD [ "/parcel_tracking_service" ]