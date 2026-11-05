module.exports = (srv) => {
    srv.on('savyasachicapm', (req, res) => {
        return "Hello " + req.data.input;

    })
}