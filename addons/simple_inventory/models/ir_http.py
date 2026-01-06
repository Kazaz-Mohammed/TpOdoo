# -*- coding: utf-8 -*-

from odoo.addons.base.models import ir_http


class IrHttp(ir_http.IrHttp):
    """Override IrHttp to add CORS headers to JSON-RPC responses"""
    
    @classmethod
    def _get_response(cls, httprequest, result, explicit_session=False):
        """Override to add CORS headers to all responses"""
        response = super()._get_response(httprequest, result, explicit_session)
        
        # Add CORS headers for JSON-RPC requests
        if '/jsonrpc' in httprequest.path:
            response.headers['Access-Control-Allow-Origin'] = '*'
            response.headers['Access-Control-Allow-Methods'] = 'GET, POST, OPTIONS'
            response.headers['Access-Control-Allow-Headers'] = 'Content-Type, Accept, Authorization'
            response.headers['Access-Control-Max-Age'] = '3600'
        
        return response

