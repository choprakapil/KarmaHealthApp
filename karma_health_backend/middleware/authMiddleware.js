module.exports = (req, res, next) => {
    const token = req.headers.authorization;
    console.log(`[Auth Middleware] Received request for: ${req.path}`);
    console.log(`[Auth Middleware] Token: ${token}`);

    if (token === '"DEV_TOKEN_FITNESS"') {
        req.user = { role: 'FITNESS_USER', id: 'uuid-1' };
        console.log('[Auth Middleware] Access Granted: FITNESS_USER');
    } else if (token === '"DEV_TOKEN_PATIENT"') {
        req.user = { role: 'PATIENT', id: 'uuid-2' };
        console.log('[Auth Middleware] Access Granted: PATIENT');
    } else if (token === '"DEV_TOKEN_DOCTOR"') {
        req.user = { role: 'DOCTOR', id: 'uuid-3' };
        console.log('[Auth Middleware] Access Granted: DOCTOR');
    } else if (token === '"DEV_TOKEN_ADMIN"') {
        req.user = { role: 'SUPER_ADMIN', id: 'uuid-4' };
        console.log('[Auth Middleware] Access Granted: SUPER_ADMIN');
    } else {
        console.log('[Auth Middleware] Access Denied: Invalid or missing token');
        return res.status(401).send('Unauthorized');
    }

    next();
};