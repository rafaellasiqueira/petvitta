describe('Alteração de dados cadastrais do cliente', () => {

    afterEach(() => {
        cy.pause();
    });

    beforeEach(() => {
        cy.visit('/cliente/perfil');
        cy.viewport(1280, 720);
    });

    function enviarFormulario() {
        cy.get('#formDadosPessoais')
            .find('button[type="submit"]')
            .click();
    }

    function validarErro(tipo, mensagem) {
        cy.get(tipo)
            .should('be.visible')
            .and('have.text', mensagem);
    }

    function validarToast(mensagem) {
        cy.get('#toast', { timeout: 6000 })
            .should('be.visible')
            .and('contain', mensagem);
    }

    it('RF0022 - Deve alterar os dados cadastrais do cliente', () => {
        cy.get('#formDadosPessoais [name="nome"]')
            .clear()
            .type('Ana Beatriz Souza');
        cy.wait(1000);

        cy.get('[name="telefone"]')
            .clear()
            .type('11988881001');
        cy.wait(1000);

        cy.get('[name="genero"]')
            .select('2');
        cy.wait(1000);

        cy.get('[name="dataNascimento"]')
            .clear()
            .type('2000-12-20');
        cy.wait(1000);

        enviarFormulario();
        validarToast('Dados salvos com sucesso!');
    });

    it('RN0026 - Não deve permitir enviar com campos vazios', () => {
        cy.get('#formDadosPessoais [name="nome"]')
            .clear();

        cy.get('[name="telefone"]')
            .clear();

        cy.get('[name="dataNascimento"]')
            .clear();

        enviarFormulario();

        validarErro(
            '#erroNome',
            'Preencha o nome.'
        );

        validarErro(
            '#erroTelefone',
            'Preencha o telefone.'
        );

        validarErro(
            '#erroDataNascimento',
            'Preencha a data de nascimento.'
        );
    });
});

