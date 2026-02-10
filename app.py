#!/usr/bin/env python3
"""
Simple Flask Web Application
Demonstrates container security scanning with Trivy
"""

from flask import Flask, jsonify, request
import os
import datetime

app = Flask(__name__)

@app.route('/')
def home():
    """Home endpoint with welcome message"""
    return jsonify({
        'message': 'Welcome to Secure Container Demo!',
        'version': '1.0.0',
        'timestamp': datetime.datetime.now().isoformat(),
        'environment': os.getenv('ENVIRONMENT', 'development')
    })

@app.route('/health')
def health():
    """Health check endpoint"""
    return jsonify({
        'status': 'healthy',
        'service': 'sample-app',
        'timestamp': datetime.datetime.now().isoformat()
    }), 200

@app.route('/info')
def info():
    """Application information endpoint"""
    return jsonify({
        'app_name': 'Sample Security App',
        'description': 'Demonstrates container security scanning with Trivy',
        'features': [
            'Docker containerization',
            'Trivy security scanning',
            'GitHub Container Registry',
            'Self-hosted GitHub Actions runner'
        ],
        'security_scanning': 'Trivy',
        'container_registry': 'ghcr.io'
    })

@app.route('/echo', methods=['POST'])
def echo():
    """Echo endpoint for testing"""
    data = request.get_json()
    return jsonify({
        'received': data,
        'timestamp': datetime.datetime.now().isoformat()
    })

if __name__ == '__main__':
    port = int(os.getenv('PORT', 8080))
    app.run(host='0.0.0.0', port=port, debug=False)
