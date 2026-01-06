#!/usr/bin/env python3
"""
Simple CORS proxy server for Odoo JSON-RPC
Run this before starting Flutter Web app
"""

from http.server import HTTPServer, BaseHTTPRequestHandler
import urllib.request
import urllib.parse

class CORSProxyHandler(BaseHTTPRequestHandler):
    def do_OPTIONS(self):
        """Handle CORS preflight requests"""
        self.send_response(200)
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
        self.send_header('Access-Control-Allow-Headers', 'Content-Type, Accept, Authorization')
        self.send_header('Access-Control-Max-Age', '3600')
        self.end_headers()
    
    def do_POST(self):
        """Proxy POST requests to Odoo and add CORS headers"""
        content_length = int(self.headers.get('Content-Length', 0))
        post_data = self.rfile.read(content_length)
        
        # Forward request to Odoo
        try:
            req = urllib.request.Request('http://127.0.0.1:8069' + self.path, data=post_data)
            req.add_header('Content-Type', self.headers.get('Content-Type', 'application/json'))
            req.add_header('Accept', self.headers.get('Accept', 'application/json'))
            
            with urllib.request.urlopen(req) as response:
                response_data = response.read()
                
                # Send response with CORS headers
                self.send_response(200)
                self.send_header('Access-Control-Allow-Origin', '*')
                self.send_header('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
                self.send_header('Access-Control-Allow-Headers', 'Content-Type, Accept, Authorization')
                self.send_header('Content-Type', 'application/json')
                self.end_headers()
                self.wfile.write(response_data)
        except Exception as e:
            self.send_response(500)
            self.send_header('Access-Control-Allow-Origin', '*')
            self.send_header('Content-Type', 'application/json')
            self.end_headers()
            error_msg = {'error': str(e)}
            self.wfile.write(str(error_msg).encode())
    
    def log_message(self, format, *args):
        """Suppress default logging"""
        pass

if __name__ == '__main__':
    import sys
    
    # Try different ports if 8080 is not available
    ports = [8080, 8081, 8082, 3000, 5000]
    server = None
    
    for port in ports:
        try:
            server = HTTPServer(('localhost', port), CORSProxyHandler)
            print(f"CORS Proxy Server running on http://localhost:{port}")
            print("Forwarding requests to http://127.0.0.1:8069")
            print("Press Ctrl+C to stop")
            break
        except OSError as e:
            if port == ports[-1]:
                print(f"Error: Could not bind to any port. Last error: {e}")
                print("Please close other applications using these ports or run as administrator")
                sys.exit(1)
            continue
    
    if server:
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            print("\nStopping proxy server...")
            server.shutdown()

