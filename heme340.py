import json
import socket
import sys
import traceback

class Server:

    def __init__(self, host, port):
        self.host = host
        self.port = port
        self.running = True  
        
    def run(self):
        print(f"Server listening on {self.host}:{self.port}")
        client_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

        client_socket.connect((self.host, self.port))

        while True:
            
            data = client_socket.recv(50000)

            decoded_data = data.decode('utf-8').split('\\r')

            if decoded_data:
                print("Data Received From Machine")
                self.process_data(decoded_data)
                print("Process finished ..!")
                exit()

    def process_data(self,segments):
        result = {
            "patient_info": {},
            "observations": []
        }
        for segment in segments:
            if segment:
                fields = segment.split('|')
                segment_name = fields[0]

                if len(fields) > 2:
                    segment_type = fields[2]
                
                    if segment_name == 'OBR' and len(fields) > 8:
                        result["patient_info"] = {
                            "patient_id": fields[3],
                            "name": fields[5],
                            "dob": fields[7],
                            "gender": fields[8],
                        }
                    
                    elif segment_name == 'OBX' and segment_type == "NM" and  len(fields) > 6:
                        if len(fields) > 3:
                            codeval = fields[3].split('^')[0]
                            codedesc = lambda fields:fields[3].split('^')[1] if len(fields[3].split('^')) > 1 else ''
                            observation = {
                                "code": codeval,
                                "description": codeval,
                                "value": fields[5],
                                "units": fields[6],
                            }
                            result["observations"].append(observation)
                            # print(observation)
                    
                    elif segment_type == "ED":
                        if len(fields) > 3:
                            codedesc = lambda fields:fields[3].split('^')[1] if len(fields[3].split('^')) > 1 else ''
                            value = fields[5].split('^')[4]                                                                            
                            observation = {
                                "code": '',
                                "description": fields[3].split('^')[0],
                                "value": value,
                                "units": '',
                            }
                            result["observations"].append(observation)
                            # print(observation)

        json_result = json.dumps(result, indent=4)
        # print("Json Data :")
        # print(json_result)  

    def stop(self):
        self.running = False     
    
    def log_exception(self, exception):
        try:
            with open("error_log.txt", "a") as log_file:
                log_file.write("Exception occurred:\n")
                log_file.write(traceback.format_exc())
                log_file.write("\n")
            print(f"Exception logged to error_log.txt")
        except Exception as e:
            print(f"Error logging exception: {e}")

if __name__ == "__main__":
    myserver = Server("192.168.29.125", 8080)
    try:
        myserver.run()
    except KeyboardInterrupt:
        print("Server interrupted. Exiting...")
    finally:
        myserver.stop()  

if __name__ == "__main__":
    if len(sys.argv) > 1:
        protocol_data = sys.argv[1]
        data = protocol_data.replace("uni://", "")
        values = data.split(',')

        host = values[0]
        port = values[1]

        print(f"Host : {host} , Type : {type(host)}")
        print(f"Port: {port} Type : {type(port)}")

        port = int(port.replace("/",""))
        myserver = Server(host, port)
        try:
            myserver.run()
        except KeyboardInterrupt:
            print("Server interrupted. Exiting...")
        finally:
            myserver.stop()  
        input("Press any key to exit")