### Code Server

## Build image 
```
docker build -t my-code-server-image .
```

## Run Image
```
docker run -d \
  --name code-server-container \
  -p 8080:8080 \
  -v "$(pwd):/home/coder/project" \
  my-code-server-image
```

## Access Code Server
http://localhost:8080
