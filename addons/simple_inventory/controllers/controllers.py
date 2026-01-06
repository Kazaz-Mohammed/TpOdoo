from odoo import http
from odoo.http import request


class CorsController(http.Controller):
    """Controller to handle CORS for JSON-RPC requests"""
    
    @http.route('/jsonrpc', type='http', auth='none', methods=['OPTIONS'], csrf=False)
    def jsonrpc_options(self, **kwargs):
        """Handle CORS preflight requests"""
        response = request.make_response('')
        response.headers['Access-Control-Allow-Origin'] = '*'
        response.headers['Access-Control-Allow-Methods'] = 'GET, POST, OPTIONS'
        response.headers['Access-Control-Allow-Headers'] = 'Content-Type, Accept, Authorization'
        response.headers['Access-Control-Max-Age'] = '3600'
        return response

